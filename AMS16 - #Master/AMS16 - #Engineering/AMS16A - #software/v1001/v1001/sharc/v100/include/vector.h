/****************************************************************************
 *
 * vector.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.11 $
 ****************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* vector.h */
#endif

#ifndef __VECTOR_DEFINED
#define __VECTOR_DEFINED

#if defined(__cplusplus) 
extern "C" {
#endif

#if (defined(__2116x__) || defined(__2126x__) || defined(__2136x__)) \
    && defined(__NOSIMD__) 

          _Pragma("linkage_name _vecdotf_nonSIMD")
  float  vecdotf( const float _x_input[], const float _y_input[], int _samples);

          _Pragma("linkage_name _vecsaddf_nonSIMD")
  float *vecsaddf(const float _input[], float _scalar,
                        float _output[], int _samples);
          _Pragma("linkage_name _vecsmltf_nonSIMD")
  float *vecsmltf(const float _input[], float _scalar,
                        float _output[], int _samples);
          _Pragma("linkage_name _vecssubf_nonSIMD")
  float *vecssubf(const float _input[], float _scalar,
                        float _output[], int _samples);

          _Pragma("linkage_name _vecvaddf_nonSIMD")
  float *vecvaddf(const float _x_input[], const float _y_input[],
                        float _output[], int _samples);
          _Pragma("linkage_name _vecvmltf_nonSIMD")
  float *vecvmltf(const float _x_input[], const float _y_input[],
                        float _output[], int _samples);
          _Pragma("linkage_name _vecvsubf_nonSIMD")
  float *vecvsubf(const float _x_input[], const float _y_input[],
                        float _output[], int _samples);

#else

  float  vecdotf( const float _x_input[], const float _y_input[], int _samples);

  float *vecsaddf(const float _input[], float _scalar,
                        float _output[], int _samples);
  float *vecsmltf(const float _input[], float _scalar,
                        float _output[], int _samples);
  float *vecssubf(const float _input[], float _scalar,
                        float _output[], int _samples);

  float *vecvaddf(const float _x_input[], const float _y_input[],
                        float _output[], int _samples);
  float *vecvmltf(const float _x_input[], const float _y_input[],
                        float _output[], int _samples);
  float *vecvsubf(const float _x_input[], const float _y_input[],
                        float _output[], int _samples);

#endif


  long double  vecdotd( const long double _x_input[], 
                        const long double _y_input[], 
                        int _samples);

  long double *vecsaddd(const long double _input[], long double _scalar,
                        long double _output[], int _samples);
  long double *vecsmltd(const long double _input[], long double _scalar,
                        long double _output[], int _samples);
  long double *vecssubd(const long double _input[], long double _scalar,
                        long double _output[], int _samples);

  long double *vecvaddd(const long double _x_input[], 
                        const long double _y_input[],
                        long double _output[], int _samples);
  long double *vecvmltd(const long double _x_input[],
                        const long double _y_input[],
                        long double _output[], int _samples);
  long double *vecvsubd(const long double _x_input[],
                        const long double _y_input[],
                        long double _output[], int _samples);


#if defined (__DOUBLES_ARE_FLOATS__)
#define vecdot( _X, _Y, _N)        vecdotf( (float*) _X, (float*) _Y, _N)
#define vecsadd(_X, _A, _Z, _N)    vecsaddf((float*) _X, _A, (float*) _Z, _N)
#define vecsmlt(_X, _A, _Z, _N)    vecsmltf((float*) _X, _A, (float*) _Z, _N)
#define vecssub(_X, _A, _Z, _N)    vecssubf((float*) _X, _A, (float*) _Z, _N)
#define vecvadd(_X, _Y, _Z, _N)    vecvaddf((float*) _X, (float*) _Y, \
                                            (float*) _Z, _N)
#define vecvmlt(_X, _Y, _Z, _N)    vecvmltf((float*) _X, (float*) _Y, \
                                            (float*) _Z, _N)
#define vecvsub(_X, _Y, _Z, _N)    vecvsubf((float*) _X, (float*) _Y, \
                                            (float*) _Z, _N)

#else /* DOUBLES ARE LONG DOUBLES */

#define vecdot( _X, _Y, _N)        vecdotd( (long double*) _X, \
                                            (long double*) _Y, _N)
#define vecsadd(_X, _A, _Z, _N)    vecsaddd((long double*) _X, _A, \
                                            (long double*) _Z, _N)
#define vecsmlt(_X, _A, _Z, _N)    vecsmltd((long double*) _X, _A, \
                                            (long double*) _Z, _N)
#define vecssub(_X, _A, _Z, _N)    vecssubd((long double*) _X, _A, \
                                            (long double*) _Z, _N)
#define vecvadd(_X, _Y, _Z, _N)    vecvaddd((long double*) _X, \
                                            (long double*) _Y, \
                                            (long double*) _Z, _N)
#define vecvmlt(_X, _Y, _Z, _N)    vecvmltd((long double*) _X, \
                                            (long double*) _Y, \
                                            (long double*) _Z, _N)
#define vecvsub(_X, _Y, _Z, _N)    vecvsubd((long double*) _X, \
                                            (long double*) _Y, \
                                            (long double*) _Z, _N)

#endif /* __DOUBLES_ARE_FLOATS__ */



#if defined(__cplusplus) 
}
#endif


#endif /*__VECTOR_DEFINED*/
