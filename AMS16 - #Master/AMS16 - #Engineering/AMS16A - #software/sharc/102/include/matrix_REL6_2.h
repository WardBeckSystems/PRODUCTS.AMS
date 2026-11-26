/************************************************************************
 *
 * matrix_REL6_2.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.10 $
 ************************************************************************/

/*
 * The names of the matrix functions available in VisualDSP++ 3.0 have been
 * rationalized to accomodate an expansion in the set of available functions
 * supported by VisualDSP++ 3.5. For backward compatibility, the header file
 * matrix_REL6_2.h defines the matrix functions that were available in
 * VisualDSP++ 3.0 and are supported in later releases.
 *
 * The header file defines prototypes for the functions:
 *
 *     matadd      - matrix addition              (renamed to matmaddf)
 *     matmul      - matrix matrix multiplication (renamed to matmmltf)
 *     matsub      - matrix subtraction           (renamed to matmsubf)
 *     matscalmult - matrix scalar multiplication (renamed to matsmltf)
 *
 * Synopsis:
 *
 *     #include <matrix.h>
 *
 *     float *matadd(float output[][],
 *                   const float x_input[][], const float y_input[][],
 *                   int rows, int columns);
 *
 *     float *matmul(float output[][],
 *                   const float x_input[][],const float y_input[][],
 *                   int x_rows, int x_columns, int y_columns);
 *
 *     float *matsub(float output[][],
 *                   const float x_input[][], const float y_input[][],
 *                   int rows, int columns);
 *
 *     float *matscalmult(float output[][],
 *                   const float input[][], float scalar,
 *                   int rows, int columns);
 */

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* matrix_REL6_2.h */
#endif

#ifndef __MATRIX_REL6_2_DEFINED
#define __MATRIX_REL6_2_DEFINED

/*
 * If the pre-defined macro __2116x__ is defined and also the macro
 * __2116x_REL6_0 then an alternative set of function prototypes and
 * overloaded functions are declared that are backward-compatible with
 * the functions provided with Release 6.0.x for the 2116x:
 *
 * Synopsis:
 *
 *     #include <matrix.h>
 *     float *matadd(const float x_input[][],const float y_input[][],
 *                   float output[][],int rows,int columns);
 *
 *     float *matmul(const float x_input[][],const float y_input[][],
 *                   float output[][],int x_rows,int x_columns,int y_columns);
 *
 *     float *matsub(const float x_input[][],const float y_input[][],
 *                   float output[][],int rows,int columns);
 *
 *     float *matscalmult(const float input[][],
 *                   float output[][],float scalar,int rows,int columns);
*/

#if defined(__2116x__) && defined(__2116x_REL6_0__)
#include <matrix_2116x_REL6_0.h>
#endif


#ifndef __2116x_REL6_0__
/* *************************  matadd ***********************
   float *matadd(float output[][],
                 const float x_input[][],
                 const float y_input[][],
                 int rows, int columns);
*/

#if defined(__cplusplus)
extern "C" {
#endif

#if defined(__NO_BUILTIN)

#if defined(__NOSIMD__)
              _Pragma("linkage_name _matadd_nonSIMD")
#endif
   float *matadd(float *_z, const float *_x, const float *_y, int _r, int _s);

#else  /* __NO_BUILTIN */


#if defined(__NOSIMD__)
              _Pragma("linkage_name ___matadd_nonSIMDPPP")
  float __pm *__mataddPPP(float __pm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s);

              _Pragma("linkage_name ___matadd_nonSIMDPPD")
  float __pm *__mataddPPD(float __pm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s);

              _Pragma("linkage_name ___matadd_nonSIMDPDP")
  float __pm *__mataddPDP(float __pm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s);

              _Pragma("linkage_name ___matadd_nonSIMDPDD")
  float __pm *__mataddPDD(float __pm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s);

              _Pragma("linkage_name ___matadd_nonSIMDDPP")
  float __dm *__mataddDPP(float __dm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s);

              _Pragma("linkage_name ___matadd_nonSIMDDPD")
  float __dm *__mataddDPD(float __dm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s);

              _Pragma("linkage_name ___matadd_nonSIMDDDP")
  float __dm *__mataddDDP(float __dm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s);

              _Pragma("linkage_name ___matadd_nonSIMDDDD")
  float __dm *__mataddDDD(float __dm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s);
#else
  float __pm *__mataddPPP(float __pm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s);
  float __pm *__mataddPPD(float __pm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s);
  float __pm *__mataddPDP(float __pm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s);
  float __pm *__mataddPDD(float __pm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s);
  float __dm *__mataddDPP(float __dm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s);
  float __dm *__mataddDPD(float __dm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s);
  float __dm *__mataddDDP(float __dm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s);
  float __dm *__mataddDDD(float __dm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s);
#endif

#define matadd(_z,_x,_y,_r,_s) __adi_generic("__matadd",_z,_x,_y)(_z,_x,_y,_r,_s)

#endif  /* __NO_BUILTIN */

#if defined(__cplusplus)
}  /* extern C */
#endif

#endif  /* __2116x_REL6_0__ */


#ifndef __2116x_REL6_0__
/* *************************  matmul ***********************
   float *matmul(float output[][],
                 const float x_input[][],
                 const float y_input[][],
                 int x_rows, int x_columns, int y_columns);
*/

#if defined(__cplusplus)
extern "C" {
#endif

#if defined(__NO_BUILTIN)
   float *matmul(float *_z, const float *_x, const float *_y, int _r, int _s, int _t);
#else  /* __NO_BUILTIN */


  float __pm *__matmulPPP(float __pm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s,int _t);
  float __pm *__matmulPPD(float __pm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s,int _t);
  float __pm *__matmulPDP(float __pm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s,int _t);
  float __pm *__matmulPDD(float __pm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s,int _t);
  float __dm *__matmulDPP(float __dm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s,int _t);
  float __dm *__matmulDPD(float __dm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s,int _t);
  float __dm *__matmulDDP(float __dm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s,int _t);
  float __dm *__matmulDDD(float __dm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s,int _t);

#define matmul(_z,_x,_y,_r,_s,_t) __adi_generic("__matmul",_z,_x,_y)(_z,_x,_y,_r,_s,_t)

#endif  /* __NO_BUILTIN */

#if defined(__cplusplus)
} /* extern C */
#endif

#endif  /*  __2116x_REL6_0__ */


#ifndef __2116x_REL6_0__
/* *************************  matsub ***********************
   float *matsub(float output[][],
                 const float x_input[][],
                 const float y_input[][],
                 int rows, int columns);
*/

#if defined(__cplusplus)
extern "C" {
#endif

#if defined(__NO_BUILTIN)

#if defined(__NOSIMD__)
              _Pragma("linkage_name _matsub_nonSIMD")
#endif
   float *matsub(float *_z, const float *_x, const float *_y, int _r, int _s);

#else  /* __NO_BUILTIN */


#if defined(__NOSIMD__)
              _Pragma("linkage_name ___matsub_nonSIMDPPP")
  float __pm *__matsubPPP(float __pm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s);

              _Pragma("linkage_name ___matsub_nonSIMDPPD")
  float __pm *__matsubPPD(float __pm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s);

              _Pragma("linkage_name ___matsub_nonSIMDPDP")
  float __pm *__matsubPDP(float __pm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s);

              _Pragma("linkage_name ___matsub_nonSIMDPDD")
  float __pm *__matsubPDD(float __pm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s);

              _Pragma("linkage_name ___matsub_nonSIMDDPP")
  float __dm *__matsubDPP(float __dm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s);

              _Pragma("linkage_name ___matsub_nonSIMDDPD")
  float __dm *__matsubDPD(float __dm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s);

              _Pragma("linkage_name ___matsub_nonSIMDDDP")
  float __dm *__matsubDDP(float __dm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s);

              _Pragma("linkage_name ___matsub_nonSIMDDDD")
  float __dm *__matsubDDD(float __dm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s);
#else
  float __pm *__matsubPPP(float __pm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s);
  float __pm *__matsubPPD(float __pm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s);
  float __pm *__matsubPDP(float __pm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s);
  float __pm *__matsubPDD(float __pm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s);
  float __dm *__matsubDPP(float __dm *_z,const float __pm *_x,
                          const float __pm *_y,int _r,int _s);
  float __dm *__matsubDPD(float __dm *_z,const float __pm *_x,
                          const float __dm *_y,int _r,int _s);
  float __dm *__matsubDDP(float __dm *_z,const float __dm *_x,
                          const float __pm *_y,int _r,int _s);
  float __dm *__matsubDDD(float __dm *_z,const float __dm *_x,
                          const float __dm *_y,int _r,int _s);
#endif

#define matsub(_z,_x,_y,_r,_s) __adi_generic("__matsub",_z,_x,_y)(_z,_x,_y,_r,_s)

#endif  /* __NO_BUILTIN */

#if defined(__cplusplus)
}  /* extern C */
#endif

#endif  /* __2116x_REL6_0__ */


#ifndef __2116x_REL6_0__
/* *************************  matscalmult ***********************
   float *matscalmult(float output[][],
                      const float input[][],
                      float scalar,
                      int rows, int columns);
*/

#if defined(__cplusplus)
extern "C" {
#endif

#if defined(__NO_BUILTIN)

#if defined(__NOSIMD__)
              _Pragma("linkage_name _matscalmult_nonSIMD")
#endif
   float *matscalmult(float *_z, const float *_x, float _a, int _r, int _s);

#else  /* __NO_BUILTIN */


#if defined(__NOSIMD__)
              _Pragma("linkage_name ___matscalmult_nonSIMDPP")
  float __pm *__matscalmultPP(float __pm *_z,const float __pm *_x,
                              float _a,int _r,int _s);

              _Pragma("linkage_name ___matscalmult_nonSIMDPD")
  float __pm *__matscalmultPD(float __pm *_z,const float __dm *_x,
                              float _a,int _r,int _s);

              _Pragma("linkage_name ___matscalmult_nonSIMDDP")
  float __dm *__matscalmultDP(float __dm *_z,const float __pm *_x,
                              float _a,int _r,int _s);

              _Pragma("linkage_name ___matscalmult_nonSIMDDD")
  float __dm *__matscalmultDD(float __dm *_z,const float __dm *_x,
                              float _a,int _r,int _s);
#else
  float __pm *__matscalmultPP(float __pm *_z,const float __pm *_x,
                              float _a,int _r,int _s);
  float __pm *__matscalmultPD(float __pm *_z,const float __dm *_x,
                              float _a,int _r,int _s);
  float __dm *__matscalmultDP(float __dm *_z,const float __pm *_x,
                              float _a,int _r,int _s);
  float __dm *__matscalmultDD(float __dm *_z,const float __dm *_x,
                              float _a,int _r,int _s);
#endif

#define matscalmult(_z,_x,_a,_r,_s) __adi_generic("__matscalmult",_z,_x)(_z,_x,_a,_r,_s)

#endif  /* __NO_BUILTIN */

#if defined(__cplusplus)
} /* extern C */
#endif

#endif  /* __2116x_REL6_0__ */

#endif  /* __MATRIX_REL6_2_DEFINED */
