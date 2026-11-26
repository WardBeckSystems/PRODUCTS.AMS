/************************************************************************
 *
 * matrix.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.12 $
 ************************************************************************/

/*
 * The header file matrix.h defines the prototypes for the functions in
 * the matrix library.
 *
 * The functions supported by the matrix library are:
 *
 *     matinv      - matrix inverse
 *     matmadd     - matrix matrix addition
 *     matmmlt     - matrix matrix multiplication
 *     matmsub     - matrix matrix subtraction
 *     matsadd     - matrix scalar addition
 *     matsmlt     - matrix scalar multiplication
 *     matssub     - matrix scalar subtraction
 *     transpm     - matrix transpose
 *
 * Synopsis:
 *
 *     #include <matrix.h>
 * 
 *     float *matinvf(float output[][], 
 *                    const float input[][],
 *                    int rows);
 *
 *     float *matmaddf(float output[][], 
 *                    const float x_input[][], const float y_input[][],
 *                    int rows, int columns);
 *
 *     float *matmmltf(float output[][],
 *                    const float x_input[][],const float y_input[][],
 *                    int x_rows, int x_columns, int y_columns);
 *
 *     float *matmsubf(float output[][],
 *                    const float x_input[][], const float y_input[][],
 *                    int rows, int columns);
 *
 *     float *matsaddf(float output[][],
 *                    const float input[][], float scalar,
 *                    int rows, int columns);
 *
 *     float *matsmltf(float output[][],
 *                    const float input[][], float scalar,
 *                    int rows, int columns);
 *
 *     float *matssubf(float output[][],
 *                    const float input[][], float scalar,
 *                    int rows, int columns);
 *
 *     float *transpmf(float output[][], 
 *                    const float input[][], 
 *                    int rows, int columns);
 * 
 *
 *
 *     double *matinv(double output[][], 
 *                    const double input[][], 
 *                    int rows);
 *
 *     double *matmadd(double output[][], 
 *                    const double x_input[][], const double y_input[][],
 *                    int rows, int columns);
 *
 *     double *matmmlt(double output[][],
 *                    const double x_input[][],const double y_input[][],
 *                    int x_rows, int x_columns, int y_columns);
 *
 *     double *matmsub(double output[][],
 *                    const double x_input[][], const double y_input[][],
 *                    int rows, int columns);
 *
 *     double *matsadd(double output[][],
 *                    const double input[][], double scalar,
 *                    int rows, int columns);
 *
 *     double *matsmlt(double output[][],
 *                    const double input[][], double scalar,
 *                    int rows, int columns);
 *
 *     double *matssub(double output[][],
 *                    const double input[][], double scalar,
 *                    int rows, int columns);
 *
 *     double *transpm(double output[][], 
 *                    const double input[][], 
 *                    int rows, int columns);
 *
 *
 *
 *     long double *matinvd(long double output[][],
 *                    const long double input[][],
 *                    int rows);
 *
 *     long double *matmaddd(long double output[][],
 *                    const long double x_input[][], 
 *                    const long double y_input[][],
 *                    int rows, int columns);
 *
 *     long double *matmmltd(long double output[][],
 *                    const long double x_input[][],
 *                    const long double y_input[][],
 *                    int x_rows, int x_columns, int y_columns);
 *
 *     long double *matmsubd(long double output[][],
 *                    const long double x_input[][], 
 *                    const long double y_input[][],
 *                    int rows, int columns);
 *
 *     long double *matsaddd(long double output[][],
 *                    const long double input[][], 
 *                    long double scalar,
 *                    int rows, int columns);
 *
 *     long double *matsmltd(long double output[][],
 *                    const long double input[][], 
 *                    long double scalar,
 *                    int rows, int columns);
 *
 *     long double *matssubd(long double output[][],
 *                    const long double input[][], 
 *                    long double scalar,
 *                    int rows, int columns);
 *
 *     long double *transpmd(long double output[][],
 *                    const long double input[][],
 *                    int rows, int columns);
 *
 */

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* matrix.h */
#endif

#ifndef __MATRIX_DEFINED
#define __MATRIX_DEFINED

/*
 * For backward compatibility with VisualDSP++ 3.0, the following matrix
 * functions are also available:
 *
 *     matadd      - equivalent to matmaddf
 *     matmul      - equivalent to matmmltf
 *     matsub      - equivalent to matmsubf
 *     matscalmult - equivalent to matsmlt
 *
 * These functions are defined in the auxilary header file matrix_REL6_2.h
 * The header file also defines an alternative set of function prototypes
 * and overloaded functions that are backward-compatible with the functions
 * provided with Release 6.0.x for the 2116x.
*/

#include <matrix_REL6_2.h>

/*
 * ---------------------------------------------------------------------------
 *
 *      Start of Utility Macros (used to define the prototypes of the single
 *                               precision versions of the matrix functions)
 *
 * ---------------------------------------------------------------------------
*/

#if defined(__NOSIMD__)
#define _NONSIMD _nonSIMD
#else
#define _NONSIMD
#endif

/* Utility macro to specify the entry point of a matrix function */

#define _PRAGMA_LINKAGE(FUNC)           _DEF_PRAGMA(FUNC,,_NONSIMD)
#define _DEF_PRAGMA(FUNC,SUFFIX,NOSIMD) _DEF_PRAGMA_ARG(                  \
                                        _DEF_PRAGMA_NAM(FUNC,SUFFIX,NOSIMD))

/* Utility macros for _DEF_PRAGMA */

#define _DEF_PRAGMA_NAM(FUNC,SUFFIX,NOSIMD) FUNC##NOSIMD##SUFFIX
#define _DEF_PRAGMA_ARG(NAME)              _DEF_PRAGMA_STRING(linkage_name NAME)
#define _DEF_PRAGMA_STRING(STRING)         _Pragma(#STRING)


/* Utility macros to generate prototype(s) for single-precision matmadd */

#define _PROTOTYPE_matmaddf(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)   \
            _DEF_MATMADD32(f,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _PROTOTYPE_matmadd(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)    \
            _DEF_MATMADD32(,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _DEF_MATMADD32(NAME_T,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T) \
            _DEF_PRAGMA(___matadd,SUFFIX,_NONSIMD)                       \
            ARG1_T##__matmadd##NAME_T##SUFFIX(ARG1_T##_z,                \
                                              const ARG2_T##_x,          \
                                              const ARG3_T##_y,          \
                                              ARG4_T _r, ARG5_T _s)


/* Utility macros to generate prototype(s) for single-precision matmmlt */

#define _PROTOTYPE_matmmltf(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T,ARG6_T)  \
            _DEF_MATMMLT32(f,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T,ARG6_T)

#define _PROTOTYPE_matmmlt(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T,ARG6_T)   \
            _DEF_MATMMLT32(,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T,ARG6_T)

#define _DEF_MATMMLT32(NAME_T,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T,ARG6_T)\
            _DEF_PRAGMA(___matmul,SUFFIX,)                                     \
            ARG1_T##__matmmlt##NAME_T##SUFFIX(ARG1_T##_z,                      \
                                              const ARG2_T##_x,                \
                                              const ARG3_T##_y,                \
                                              ARG4_T _r, ARG5_T _s, ARG6_T _t)


/* Utility macros to generate prototype(s) for single-precision matmsub */

#define _PROTOTYPE_matmsubf(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)   \
            _DEF_MATMSUB32(f,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _PROTOTYPE_matmsub(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)    \
            _DEF_MATMSUB32(,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _DEF_MATMSUB32(NAME_T,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T) \
            _DEF_PRAGMA(___matsub,SUFFIX,_NONSIMD)                       \
            ARG1_T##__matmsub##NAME_T##SUFFIX(ARG1_T##_z,                \
                                              const ARG2_T##_x,          \
                                              const ARG3_T##_y,          \
                                              ARG4_T _r, ARG5_T _s)


/* Utility macros to generate prototype(s) for single-precision matsadd */

#define _PROTOTYPE_matsaddf(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)   \
            _DEF_MATSADD32(f,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _PROTOTYPE_matsadd(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)    \
            _DEF_MATSADD32(,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _DEF_MATSADD32(NAME_T,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T) \
            _DEF_PRAGMA(___matscaladd,SUFFIX,_NONSIMD)                   \
            ARG1_T##__matsadd##NAME_T##SUFFIX(ARG1_T##_z,                \
                                              const ARG2_T##_x,          \
                                              ARG3_T _a,                 \
                                              ARG4_T _r, ARG5_T _s)


/* Utility macros to generate prototype(s) for single-precision matsmlt */

#define _PROTOTYPE_matsmltf(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)   \
            _DEF_MATSMLT32(f,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _PROTOTYPE_matsmlt(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)    \
            _DEF_MATSMLT32(,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _DEF_MATSMLT32(NAME_T,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T) \
            _DEF_PRAGMA(___matscalmult,SUFFIX,_NONSIMD)                  \
            ARG1_T##__matsmlt##NAME_T##SUFFIX(ARG1_T##_z,                \
                                              const ARG2_T##_x,          \
                                              ARG3_T _a,                 \
                                              ARG4_T _r, ARG5_T _s)


/* Utility macros to generate prototype(s) for single-precision matssub */

#define _PROTOTYPE_matssubf(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)   \
            _DEF_MATSSUB32(f,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _PROTOTYPE_matssub(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)    \
            _DEF_MATSSUB32(,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _DEF_MATSSUB32(NAME_T,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T) \
            _DEF_PRAGMA(___matscalsub,SUFFIX,_NONSIMD)                   \
            ARG1_T##__matssub##NAME_T##SUFFIX(ARG1_T##_z,                \
                                              const ARG2_T##_x,          \
                                              ARG3_T _a,                 \
                                              ARG4_T _r, ARG5_T _s)


/* Utility macros to generate prototype(s) for single-precision transpm */

#define _PROTOTYPE_transpmf(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T)          \
            _DEF_TRANSPM32(f,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T)

#define _DEF_TRANSPM32(NAME_T,SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T)        \
            _DEF_PRAGMA(___transpm,SUFFIX,)                              \
            ARG1_T##__transpm##NAME_T##SUFFIX(ARG1_T##_z,                \
                                              const ARG2_T##_x,          \
                                              ARG3_T _r, ARG4_T _s)
/*
 * ---------------------------------------------------------------------------
 *
 *      End of Utility Macros
 *
 * ---------------------------------------------------------------------------
*/

#if defined(__cplusplus)
extern "C" {
#endif

/* *************************  matinv ***********************
   float *matinvf(float output[][],
                  const float input[][],
                  int rows);

   double *matinv(double output[][],
                  const double input[][],
                  int rows);

   long double *matinvd(long double output[][],
                  const long double input[][],
                  int rows);
*/

              _Pragma("linkage_name _matinv")
  float *matinvf(float *_z, const float *_x, int _r);

  long double *matinvd(long double *_z, const long double *_x, int _r);

#if defined(__DOUBLES_ARE_FLOATS__)
#define matinv(_z,_x,_r) matinvf((float *)(_z), (float *)(_x), (_r))
#else
#define matinv(_z,_x,_r) matinvd((long double *)(_z), (long double *)(_x), (_r))
#endif


/* *************************  matmadd ***********************
   float *matmaddf(float output[][],
                   const float x_input[][],
                   const float y_input[][],
                   int rows, int columns);

   double *matmadd(double output[][],
                   const double x_input[][],
                   const double y_input[][],
                   int rows, int columns);

   long double *matmaddd(long double output[][],
                   const long double x_input[][],
                   const long double y_input[][],
                   int rows, int columns);
*/

          /* --- Prototype(s) for matmaddf --- */

#if defined(__NO_BUILTIN)

              _PRAGMA_LINKAGE(_matmadd)
   float *matmaddf(float *_z, const float *_x, const float *_y, int _r, int _s);

#else  /* __NO_BUILTIN */

_PROTOTYPE_matmaddf(DDD,float __dm *, float __dm *, float __dm *, int, int);
_PROTOTYPE_matmaddf(DDP,float __dm *, float __dm *, float __pm *, int, int);
_PROTOTYPE_matmaddf(DPD,float __dm *, float __pm *, float __dm *, int, int);
_PROTOTYPE_matmaddf(DPP,float __dm *, float __pm *, float __pm *, int, int);
_PROTOTYPE_matmaddf(PDD,float __pm *, float __dm *, float __dm *, int, int);
_PROTOTYPE_matmaddf(PDP,float __pm *, float __dm *, float __pm *, int, int);
_PROTOTYPE_matmaddf(PPD,float __pm *, float __pm *, float __dm *, int, int);
_PROTOTYPE_matmaddf(PPP,float __pm *, float __pm *, float __pm *, int, int);

#define matmaddf(_z,_x,_y,_r,_s) __adi_generic("__matmaddf",_z,_x,_y)(_z,_x,_y,_r,_s)

#endif  /* __NO_BUILTIN */

          /* --- Prototype for matmaddd --- */

              _Pragma("linkage_name _mataddd")
   long double *matmaddd(long double *_z,
                         const long double *_x,
                         const long double *_y, int _r, int _s);

          /* --- Prototype(s) for matmadd --- */

#if !defined(__DOUBLES_ARE_FLOATS__) || defined(__NO_BUILTIN)

#if defined(__DOUBLES_ARE_FLOATS__)
              _PRAGMA_LINKAGE(_matadd)
#else
              _Pragma("linkage_name _mataddd")
#endif

   double *matmadd(double *_z, const double *_x, const double *_y, int _r, int _s);

#else  /* !__DOUBLES_ARE_FLOATS__ */

_PROTOTYPE_matmadd(DDD,double __dm *, double __dm *, double __dm *, int, int);
_PROTOTYPE_matmadd(DDP,double __dm *, double __dm *, double __pm *, int, int);
_PROTOTYPE_matmadd(DPD,double __dm *, double __pm *, double __dm *, int, int);
_PROTOTYPE_matmadd(DPP,double __dm *, double __pm *, double __pm *, int, int);
_PROTOTYPE_matmadd(PDD,double __pm *, double __dm *, double __dm *, int, int);
_PROTOTYPE_matmadd(PDP,double __pm *, double __dm *, double __pm *, int, int);
_PROTOTYPE_matmadd(PPD,double __pm *, double __pm *, double __dm *, int, int);
_PROTOTYPE_matmadd(PPP,double __pm *, double __pm *, double __pm *, int, int);

#define matmadd(_z,_x,_y,_r,_s) __adi_generic("__matmadd",_z,_x,_y)(_z,_x,_y,_r,_s)

#endif  /* !__DOUBLES_ARE_FLOATS__ */


/* *************************  matmmlt ***********************
   float *matmmltf(float output[][],
                   const float x_input[][],
                   const float y_input[][],
                   int x_rows, int x_columns, int y_columns);

   double *matmmlt(double output[][],
                   const double x_input[][],
                   const double y_input[][],
                   int x_rows, int x_columns, int y_columns);

   long double *matmmltd(long double output[][],
                   const long double x_input[][],
                   const long double y_input[][],
                   int x_rows, int x_columns, int y_columns);
*/

          /* --- Prototype(s) for matmmltf --- */

#if defined(__NO_BUILTIN)
              _Pragma("linkage_name _matmul")
   float *matmmltf(float *_z, const float *_x, const float *_y, int _r, int _s, int _t);
#else

_PROTOTYPE_matmmltf(DDD,float __dm *, float __dm *, float __dm *, int, int, int);
_PROTOTYPE_matmmltf(DDP,float __dm *, float __dm *, float __pm *, int, int, int);
_PROTOTYPE_matmmltf(DPD,float __dm *, float __pm *, float __dm *, int, int, int);
_PROTOTYPE_matmmltf(DPP,float __dm *, float __pm *, float __pm *, int, int, int);
_PROTOTYPE_matmmltf(PDD,float __pm *, float __dm *, float __dm *, int, int, int);
_PROTOTYPE_matmmltf(PDP,float __pm *, float __dm *, float __pm *, int, int, int);
_PROTOTYPE_matmmltf(PPD,float __pm *, float __pm *, float __dm *, int, int, int);
_PROTOTYPE_matmmltf(PPP,float __pm *, float __pm *, float __pm *, int, int, int);

#define matmmltf(_z,_x,_y,_r,_s,_t) __adi_generic("__matmmltf",_z,_x,_y)(_z,_x,_y,_r,_s,_t)

#endif  /* __NO_BUILTIN */

          /* --- Prototype for matmmltd --- */

              _Pragma("linkage_name _matmuld")
   long double *matmmltd(long double *_z,
                         const long double *_x,
                         const long double *_y, int _r, int _s, int _t);

          /* --- Prototype(s) for matmmlt --- */

#if !defined(__DOUBLES_ARE_FLOATS__) || defined(__NO_BUILTIN)

#if defined(__DOUBLES_ARE_FLOATS__)
              _Pragma("linkage_name _matmul")
#else
              _Pragma("linkage_name _matmuld")
#endif

   double *matmmlt(double *_z, const double *_x, const double *_y, int _r, int _s, int _t);

#else  /* !__DOUBLES_ARE_FLOATS__ */

_PROTOTYPE_matmmlt(DDD,double __dm *, double __dm *, double __dm *, int, int, int);
_PROTOTYPE_matmmlt(DDP,double __dm *, double __dm *, double __pm *, int, int, int);
_PROTOTYPE_matmmlt(DPD,double __dm *, double __pm *, double __dm *, int, int, int);
_PROTOTYPE_matmmlt(DPP,double __dm *, double __pm *, double __pm *, int, int, int);
_PROTOTYPE_matmmlt(PDD,double __pm *, double __dm *, double __dm *, int, int, int);
_PROTOTYPE_matmmlt(PDP,double __pm *, double __dm *, double __pm *, int, int, int);
_PROTOTYPE_matmmlt(PPD,double __pm *, double __pm *, double __dm *, int, int, int);
_PROTOTYPE_matmmlt(PPP,double __pm *, double __pm *, double __pm *, int, int, int);

#define matmmlt(_z,_x,_y,_r,_s,_t) __adi_generic("__matmmlt",_z,_x,_y)(_z,_x,_y,_r,_s,_t)

#endif  /* !__DOUBLES_ARE_FLOATS__ */


/* *************************  matmsub ***********************
   float *matmsubf(float output[][],
                   const float x_input[][],
                   const float y_input[][],
                   int rows, int columns);

   double *matmsub(double output[][],
                   const double x_input[][],
                   const double y_input[][],
                   int rows, int columns);

   long double *matmsubd(long double output[][],
                   const long double x_input[][],
                   const long double y_input[][],
                   int rows, int columns);
*/

          /* --- Prototype(s) for matmsubf --- */

#if defined(__NO_BUILTIN)

              _PRAGMA_LINKAGE(_matsub)
   float *matmsubf(float *_z, const float *_x, const float *_y, int _r, int _s);

#else  /* __NO_BUILTIN */

_PROTOTYPE_matmsubf(DDD,float __dm *, float __dm *, float __dm *, int, int);
_PROTOTYPE_matmsubf(DDP,float __dm *, float __dm *, float __pm *, int, int);
_PROTOTYPE_matmsubf(DPD,float __dm *, float __pm *, float __dm *, int, int);
_PROTOTYPE_matmsubf(DPP,float __dm *, float __pm *, float __pm *, int, int);
_PROTOTYPE_matmsubf(PDD,float __pm *, float __dm *, float __dm *, int, int);
_PROTOTYPE_matmsubf(PDP,float __pm *, float __dm *, float __pm *, int, int);
_PROTOTYPE_matmsubf(PPD,float __pm *, float __pm *, float __dm *, int, int);
_PROTOTYPE_matmsubf(PPP,float __pm *, float __pm *, float __pm *, int, int);

#define matmsubf(_z,_x,_y,_r,_s) __adi_generic("__matmsubf",_z,_x,_y)(_z,_x,_y,_r,_s)

#endif  /* __NO_BUILTIN */

          /* --- Prototype for matmsubd --- */

              _Pragma("linkage_name _matsubd")
   long double *matmsubd(long double *_z,
                         const long double *_x,
                         const long double *_y, int _r, int _s);

          /* --- Prototype(s) for matmsub --- */

#if !defined(__DOUBLES_ARE_FLOATS__) || defined(__NO_BUILTIN)

#if defined(__DOUBLES_ARE_FLOATS__)
              _PRAGMA_LINKAGE(_matsub)
#else
              _Pragma("linkage_name _matsubd")
#endif

   double *matmsub(double *_z, const double *_x, const double *_y, int _r, int _s);

#else  /* !__DOUBLES_ARE_FLOATS__ */

_PROTOTYPE_matmsub(DDD,double __dm *, double __dm *, double __dm *, int, int);
_PROTOTYPE_matmsub(DDP,double __dm *, double __dm *, double __pm *, int, int);
_PROTOTYPE_matmsub(DPD,double __dm *, double __pm *, double __dm *, int, int);
_PROTOTYPE_matmsub(DPP,double __dm *, double __pm *, double __pm *, int, int);
_PROTOTYPE_matmsub(PDD,double __pm *, double __dm *, double __dm *, int, int);
_PROTOTYPE_matmsub(PDP,double __pm *, double __dm *, double __pm *, int, int);
_PROTOTYPE_matmsub(PPD,double __pm *, double __pm *, double __dm *, int, int);
_PROTOTYPE_matmsub(PPP,double __pm *, double __pm *, double __pm *, int, int);

#define matmsub(_z,_x,_y,_r,_s) __adi_generic("__matmsub",_z,_x,_y)(_z,_x,_y,_r,_s)

#endif  /* !__DOUBLES_ARE_FLOATS__ */


/* *************************  matsadd ***********************
   float *matsaddf(float output[][],
                   const float x_input[][],
                   float scalar,
                   int rows, int columns);

   double *matsadd(double output[][],
                   const double x_input[][],
                   double scalar,
                   int rows, int columns);

   long double *matsaddd(long double output[][],
                   const long double x_input[][],
                   long double scalar,
                   int rows, int columns);
*/

          /* --- Prototype(s) for matsaddf --- */

#if defined(__NO_BUILTIN)

              _PRAGMA_LINKAGE(_matscaladd)
   float *matsaddf(float *_z, const float *_x, float _a, int _r, int _s);

#else

_PROTOTYPE_matsaddf(DD,float __dm *, float __dm *, float, int, int);
_PROTOTYPE_matsaddf(DP,float __dm *, float __pm *, float, int, int);
_PROTOTYPE_matsaddf(PD,float __pm *, float __dm *, float, int, int);
_PROTOTYPE_matsaddf(PP,float __pm *, float __pm *, float, int, int);

#define matsaddf(_z,_x,_a,_r,_s) __adi_generic("__matsaddf",_z,_x)(_z,_x,_a,_r,_s)

#endif

          /* --- Prototype for matsaddd --- */

              _Pragma("linkage_name _matscaladdd")
   long double *matsaddd(long double *_z,
                         const long double *_x,
                         long double _a,
                         int _r, int _s);

          /* --- Prototype(s) for matsadd --- */

#if !defined(__DOUBLES_ARE_FLOATS__) || defined(__NO_BUILTIN)

#if defined(__DOUBLES_ARE_FLOATS__)
              _PRAGMA_LINKAGE(_matscaladd)
#else
              _Pragma("linkage_name _matscaladdd")
#endif

   double *matsadd(double *_z, const double *_x, double _a, int _r, int _s);

#else  /* !__DOUBLES_ARE_FLOATS__ */

_PROTOTYPE_matsadd(DD,double __dm *, double __dm *, double, int, int);
_PROTOTYPE_matsadd(DP,double __dm *, double __pm *, double, int, int);
_PROTOTYPE_matsadd(PD,double __pm *, double __dm *, double, int, int);
_PROTOTYPE_matsadd(PP,double __pm *, double __pm *, double, int, int);

#define matsadd(_z,_x,_a,_r,_s) __adi_generic("__matsadd",_z,_x)(_z,_x,_a,_r,_s)

#endif  /* !__DOUBLES_ARE_FLOATS__ */


/* *************************  matsmlt ***********************
   float *matsmltf(float output[][],
                   const float x_input[][],
                   float scalar,
                   int rows, int columns);

   double *matsmlt(double output[][],
                   const double x_input[][],
                   double scalar,
                   int rows, int columns);

   long double *matsmltd(long double output[][],
                   const long double x_input[][],
                   long double scalar,
                   int rows, int columns);
*/

          /* --- Prototype(s) for matsmltf --- */

#if defined(__NO_BUILTIN)

              _PRAGMA_LINKAGE(_matscalmult)
   float *matsmltf(float *_z, const float *_x, float _a, int _r, int _s);

#else

_PROTOTYPE_matsmltf(DD,float __dm *, float __dm *, float, int, int);
_PROTOTYPE_matsmltf(DP,float __dm *, float __pm *, float, int, int);
_PROTOTYPE_matsmltf(PD,float __pm *, float __dm *, float, int, int);
_PROTOTYPE_matsmltf(PP,float __pm *, float __pm *, float, int, int);

#define matsmltf(_z,_x,_a,_r,_s) __adi_generic("__matsmltf",_z,_x)(_z,_x,_a,_r,_s)

#endif

          /* --- Prototype for matsmltd --- */

              _Pragma("linkage_name _matscalmultd")
   long double *matsmltd(long double *_z,
                         const long double *_x,
                         long double _a,
                         int _r, int _s);

          /* --- Prototype(s) for matsmlt --- */

#if !defined(__DOUBLES_ARE_FLOATS__) || defined(__NO_BUILTIN)

#if defined(__DOUBLES_ARE_FLOATS__)
              _PRAGMA_LINKAGE(_matscalmult)
#else
              _Pragma("linkage_name _matscalmultd")
#endif

   double *matsmlt(double *_z, const double *_x, double _a, int _r, int _s);

#else  /* !__DOUBLES_ARE_FLOATS__ */

_PROTOTYPE_matsmlt(DD,double __dm *, double __dm *, double, int, int);
_PROTOTYPE_matsmlt(DP,double __dm *, double __pm *, double, int, int);
_PROTOTYPE_matsmlt(PD,double __pm *, double __dm *, double, int, int);
_PROTOTYPE_matsmlt(PP,double __pm *, double __pm *, double, int, int);

#define matsmlt(_z,_x,_a,_r,_s) __adi_generic("__matsmlt",_z,_x)(_z,_x,_a,_r,_s)

#endif  /* !__DOUBLES_ARE_FLOATS__ */


/* *************************  matssub ***********************
   float *matssubf(float output[][],
                   const float x_input[][],
                   float scalar,
                   int rows, int columns);

   double *matssub(double output[][],
                   const double x_input[][],
                   double scalar,
                   int rows, int columns);

   long double *matssubd(long double output[][],
                   const long double x_input[][],
                   long double scalar,
                   int rows, int columns);
*/

          /* --- Prototype(s) for matssubf --- */

#if defined(__NO_BUILTIN)

              _PRAGMA_LINKAGE(_matscalsub)
   float *matssubf(float *_z, const float *_x, float _a, int _r, int _s);

#else

_PROTOTYPE_matssubf(DD,float __dm *, float __dm *, float, int, int);
_PROTOTYPE_matssubf(DP,float __dm *, float __pm *, float, int, int);
_PROTOTYPE_matssubf(PD,float __pm *, float __dm *, float, int, int);
_PROTOTYPE_matssubf(PP,float __pm *, float __pm *, float, int, int);

#define matssubf(_z,_x,_a,_r,_s) __adi_generic("__matssubf",_z,_x)(_z,_x,_a,_r,_s)

#endif

          /* --- Prototype for matssubd --- */

              _Pragma("linkage_name _matscalsubd")
   long double *matssubd(long double *_z,
                         const long double *_x,
                         long double _a,
                         int _r, int _s);

          /* --- Prototype(s) for matssub --- */

#if !defined(__DOUBLES_ARE_FLOATS__) || defined(__NO_BUILTIN)

#if defined(__DOUBLES_ARE_FLOATS__)
              _PRAGMA_LINKAGE(_matscalsub)
#else
              _Pragma("linkage_name _matscalsubd")
#endif

   double *matssub(double *_z, const double *_x, double _a, int _r, int _s);

#else  /* !__DOUBLES_ARE_FLOATS__ */

_PROTOTYPE_matssub(DD,double __dm *, double __dm *, double, int, int);
_PROTOTYPE_matssub(DP,double __dm *, double __pm *, double, int, int);
_PROTOTYPE_matssub(PD,double __pm *, double __dm *, double, int, int);
_PROTOTYPE_matssub(PP,double __pm *, double __pm *, double, int, int);

#define matssub(_z,_x,_a,_r,_s) __adi_generic("__matssub",_z,_x)(_z,_x,_a,_r,_s)

#endif  /* !__DOUBLES_ARE_FLOATS__ */

/* *************************  transpm ***********************
   float *transpmf(float output[][],
                   const float input[][],
                   int rows, int columns);

   double *transpm(double output[][],
                   const double input[][],
                   int rows, int columns);

   long double *transpmd(long double output[][],
                  const long double input[][],
                  int rows, int columns);
*/

          /* --- Prototype(s) for transpmf --- */

#if defined(__NO_BUILTIN)

              _Pragma("linkage_name _transpm")
   float *transpmf(float *_z, const float *_x, int _rows, int _columns);

#else

_PROTOTYPE_transpmf(DD,float __dm *, float __dm *, int, int);
_PROTOTYPE_transpmf(DP,float __dm *, float __pm *, int, int);
_PROTOTYPE_transpmf(PD,float __pm *, float __dm *, int, int);
_PROTOTYPE_transpmf(PP,float __pm *, float __pm *, int, int);

#define transpmf(_z,_x,_r,_s) __adi_generic("__transpmf",_z,_x)(_z,_x,_r,_s)

#endif

          /* --- Prototype for transpmd --- */

   long double *transpmd(long double *_z,
                         const long double *_x,
                         int _rows, int _columns);

          /* --- Prototype(s) for transpm --- */

#if defined(__DOUBLES_ARE_FLOATS__)
#define transpm(_z,_x,_r,_s) transpmf((float *)(_z), (float *)(_x), (_r), (_s))
#else
#define transpm(_z,_x,_r,_s) transpmd((long double *)(_z), (long double *)(_x), (_r), (_s))
#endif


#if defined(__cplusplus)
}
#endif

#endif /* __MATRIX_DEFINED */
