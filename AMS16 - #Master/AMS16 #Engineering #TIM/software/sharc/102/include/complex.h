/************************************************************************
 *
 * complex.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.10 $
 ************************************************************************/

/* 
    ! This implementation is not compatible with the C++ implementation.
      For this reason the label "__COMPLEX_DEFINED" guarding the file is
      the same as the one used for the C++ header <complex> to prevent 
      inclusion of both complex headers within one program.

      Use this interface for C and C++ programs.
      For C++ programs, the header <complex> should be first choice.
*/ 

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* complex.h */
#endif

#ifndef __COMPLEX_DEFINED    
#define __COMPLEX_DEFINED


/* Type Definition */

  typedef struct {
     float re;
     float im;
  } complex_float ;


  typedef struct {
     long double re;
     long double im;
  } complex_long_double ;

#ifdef __DOUBLES_ARE_FLOATS__          /* 32-bit doubles */
  typedef complex_float          complex_double;
#else                                  /* 64-bit doubles */
  typedef complex_long_double    complex_double;
#endif

/* Complex Operators */

#if defined(__cplusplus)
extern "C" {
#endif

  complex_float caddf(complex_float _a, complex_float _b);
  complex_float csubf(complex_float _a, complex_float _b);
  complex_float cdivf(complex_float _a, complex_float _b);
  complex_float cmltf(complex_float _a, complex_float _b);
  complex_float conjf(complex_float _a);

  complex_float polarf(float _mag, float _phase);
  float         cartesianf(complex_float _a, float* _phase);
  float         cabsf(complex_float _a);
  complex_float normf(complex_float _a);
  float         argf(complex_float _a);

  complex_float cexpf(complex_float _a);


  complex_long_double caddd(complex_long_double _a, complex_long_double _b);
  complex_long_double csubd(complex_long_double _a, complex_long_double _b);
  complex_long_double cdivd(complex_long_double _a, complex_long_double _b);
  complex_long_double cmltd(complex_long_double _a, complex_long_double _b);
  complex_long_double conjd(complex_long_double _a);

  complex_long_double polard(long double _mag, long double _phase);
  long double         cartesiand(complex_long_double _a, long double* _phase);
  long double         cabsd(complex_long_double _a);
  complex_long_double normd(complex_long_double _a);
  long double         argd(complex_long_double _a);

  complex_long_double cexpd(complex_long_double _a);


#ifdef __DOUBLES_ARE_FLOATS__ 
                          _Pragma("linkage_name _caddf")
#else
                          _Pragma("linkage_name _caddd")
#endif
  complex_double cadd(complex_double _a, complex_double _b);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _csubf")
#else
                          _Pragma("linkage_name _csubd")
#endif
  complex_double csub(complex_double _a, complex_double _b);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _cdivf")
#else
                          _Pragma("linkage_name _cdivd")
#endif
  complex_double cdiv(complex_double _a, complex_double _b);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _cmltf")
#else
                          _Pragma("linkage_name _cmltd")
#endif
  complex_double cmlt(complex_double _a, complex_double _b);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _conjf")
#else
                          _Pragma("linkage_name _conjd")
#endif
  complex_double conj(complex_double _a);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _polarf")
#else
                          _Pragma("linkage_name _polard")
#endif
  complex_double polar(double _mag, double _phase);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _cartesianf")
#else
                          _Pragma("linkage_name _cartesiand")
#endif
  double cartesian(complex_double _a, double* _phase);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _normf")
#else
                          _Pragma("linkage_name _normd")
#endif
  complex_double norm(complex_double _a);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _cabsf")
#else
                          _Pragma("linkage_name _cabsd")
#endif
  double cabs(complex_double _a);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _argf")
#else
                          _Pragma("linkage_name _argd")
#endif
  double arg(complex_double _a);

#ifdef __DOUBLES_ARE_FLOATS__
                          _Pragma("linkage_name _cexpf")
#else
                          _Pragma("linkage_name _cexpd")
#endif
  complex_double cexp(complex_double _a);


#if defined(__cplusplus)
}
#endif 


#endif      /* __COMPLEX_DEFINED */
