/*******************************************************************************
 *
 * stats.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.12 $
 ******************************************************************************/

/*
 * The header file stats.h defines the prototypes for the functions in
 * the statistical library.
 *
 * The functions supported by the statistical library are:
 *
 *     autocoh     - autocoherence
 *     autocorr    - autocorrelation
 *     crosscoh    - cross-coherence
 *     crosscorr   - cross-correlation
 *     histogram   - histogram
 *     mean        - mean
 *     rms         - root mean square
 *     var         - variance
 *     zero_cross  - number of zero crossings
 *
 * Synopsis:
 *
 *     #include <stats.h>
 *     float *autocohf(float output[],
 *                     const float input[], int samples, int lags);
 *
 *     float *autocorrf(float output[],
 *                     const float input[], int samples, int lags);
 *
 *     float *crosscohf(float output[],
 *                     const float x_input[],
 *                     const float y_input[], int samples, int lags);
 *
 *     float *crosscorrf(float output[],
 *                     const float x_input[],
 *                     const float y_input[], int samples, int lags);
 *
 *     int   *histogram(int output[],
 *                     const int input[],
 *                     int out_length, int samples, int bin_size);
 *
 *     float meanf(const float input[], int samples);
 *
 *     float rmsf (const float input[], int samples);
 *
 *     float varf (const float input[], int samples);
 *
 *     int   zero_crossf(const float input[], int samples);
 *
 *
 *
 *     double *autocoh(double output[],
 *                     const double input[], int samples, int lags);
 *
 *     double *autocorr(double output[],
 *                     const double input[], int samples, int lags);
 *
 *     double *crosscoh(double output[],
 *                     const double x_input[],
 *                     const double y_input[], int samples, int lags);
 *
 *     double *crosscorr(double output[],
 *                     const double x_input[],
 *                     const double y_input[], int samples, int lags);
 *
 *     double mean(const double input[], int samples);
 *
 *     double rms (const double input[], int samples);
 *
 *     double var (const double input[], int samples);
 *
 *     int    zero_cross(const double input[], int samples);
 *
 *
 *
 *     long double *autocohd(long double output[],
 *                      const long double input[], int samples, int lags);
 *
 *     long double *autocorrd(long double output[],
 *                      const long double input[], int samples, int lags);
 *
 *     long double *crosscohd(long double output[],
 *                      const long double x_input[],
 *                      const long double y_input[], int samples, int lags);
 *
 *     long double *crosscorrd(long double output[],
 *                      const long double x_input[],
 *                      const long double y_input[], int samples, int lags);
 *
 *     long double meand(const long double input[], int samples);
 *
 *     long double rmsd (const long double input[], int samples);
 *
 *     long double vard (const long double input[], int samples);
 *
 *     int         zero_crossd(const long double input[], int samples);
 *
*/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* stats.h */
#endif

#ifndef __STATS_DEFINED
#define __STATS_DEFINED

/*
 * If the pre-defined macro __2116x__ is defined and also the macro
 * __2116x_REL6_0 then an alternative set of function prototypes and
 * overloaded functions are declared that are backward-compatible with
 * the functions provided with Release 6.0.x for the 2116x. These
 * alternative definitions are defined in the header file stats_2116x_REL6.0.h.
*/

#if defined(__2116x__) && defined(__2116x_REL6_0__)
#include <stats_2116x_REL6_0.h>
#else

/*
 * -------------------------------------------------------------------------
 *
 *     Start of Utility Macros (used to define the prototypes of the single
 *                              precision versions of the statistical functions)
 *
 * -------------------------------------------------------------------------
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

/* Utility macros to generate prototype(s) for histogram */

#define _PROTOTYPE_histogram(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T) \
            _DEF_HISTOGRAM32(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)

#define _DEF_HISTOGRAM32(SUFFIX,ARG1_T,ARG2_T,ARG3_T,ARG4_T,ARG5_T)     \
            _DEF_PRAGMA(___histogram,SUFFIX,)                           \
            ARG1_T __histogram##SUFFIX(ARG1_T##_output,                 \
                                       ARG2_T##_input,                  \
                                       ARG3_T _outlen,                  \
                                       ARG4_T _samples,                 \
                                       ARG5_T _binsize)

/* Utility macros to generate prototypes for single-precision mean, rms, var */

#define _PROTOTYPE_meanf(FUNC_T,SUFFIX,ARG1_T,ARG2_T)   \
            _DEF_MEANF(SUFFIX,FUNC_T,ARG1_T,ARG2_T)

#define _PROTOTYPE_rmsf(FUNC_T,SUFFIX,ARG1_T,ARG2_T)    \
            _DEF_RMSF(SUFFIX,FUNC_T,ARG1_T,ARG2_T)

#define _PROTOTYPE_varf(FUNC_T,SUFFIX,ARG1_T,ARG2_T)    \
            _DEF_VARF(SUFFIX,FUNC_T,ARG1_T,ARG2_T)

#define _DEF_MEANF(SUFFIX,FUNC_T,ARG1_T,ARG2_T)         \
            _DEF_PRAGMA(___meanf,SUFFIX,_NONSIMD)       \
            FUNC_T __meanf##SUFFIX(ARG1_T _input,       \
                                   ARG2_T _samples)

#define _DEF_RMSF(SUFFIX,FUNC_T,ARG1_T,ARG2_T)          \
            _DEF_PRAGMA(___rmsf,SUFFIX,_NONSIMD)        \
            FUNC_T __rmsf##SUFFIX(ARG1_T _input,        \
                                  ARG2_T _samples)

#define _DEF_VARF(SUFFIX,FUNC_T,ARG1_T,ARG2_T)          \
            _DEF_PRAGMA(___varf,SUFFIX,_NONSIMD)        \
            FUNC_T __varf##SUFFIX(ARG1_T _input,        \
                                  ARG2_T _samples)

/* Utility macros to generate prototype(s) for single-precision zero_cross */

#define _PROTOTYPE_zero_crossf(SUFFIX,ARG1_T,ARG2_T)    \
            _DEF_ZERO_CROSS32F(SUFFIX,ARG1_T,ARG2_T)

#define _DEF_ZERO_CROSS32F(SUFFIX,ARG1_T,ARG2_T)        \
            _DEF_PRAGMA(___zero_crossf,SUFFIX,)         \
            int __zero_crossf##SUFFIX(ARG1_T _input,    \
                                      ARG2_T _samples)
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

/* ************************* autocoh **************************
   float *autocohf(float output[],
                   const float input[], int samples, int lags);

   double *autocoh(double output[],
                   const double input[], int samples, int lags);

   long double *autocohd(long double output[],
                   const long double input[], int samples, int lags);
*/

              _PRAGMA_LINKAGE(_autocohf)
   float *autocohf(float output[],
                   const float input[], int samples, int lags);

   long double *autocohd(long double output[],
                   const long double input[], int samples, int lags);

#if defined(__DOUBLES_ARE_FLOATS__)
#define autocoh(_z,_x,_n,_l) ((void *) autocohf((float *) _z, \
                                                (float *) _x, _n, _l))
#else
#define autocoh(_z,_x,_n,_l) ((void *) autocohd((long double *) _z, \
                                                (long double *) _x, _n, _l))
#endif


/* ************************* autocorr *************************
   float *autocorrf(float output[],
                    const float input[], int samples, int lags);

   double *autocorr(double output[],
                    const double input[], int samples, int lags);

   long double *autocorrd(long double output[],
                    const long double input[], int samples, int lags);
*/

              _PRAGMA_LINKAGE(_autocorrf)
   float *autocorrf(float output[],
                    const float input[], int samples, int lags);

   long double *autocorrd(long double output[],
                    const long double input[], int samples, int lags);

#if defined(__DOUBLES_ARE_FLOATS__)
#define autocorr(_z,_x,_n,_l) ((void *) autocorrf((float *) _z, \
                                                  (float *) _x, _n, _l))
#else
#define autocorr(_z,_x,_n,_l) ((void *) autocorrd((long double *) _z, \
                                                  (long double *) _x, _n, _l))
#endif


/* ************************* crosscoh *************************
   float *crosscohf(float output[],
                    const float x_input[],
                    const float y_input[], int samples, int lags);

   double *crosscoh(double output[],
                    const double x_input[],
                    const double y_input[], int samples, int lags);

   long double *crosscohd(long double output[],
                    const long double x_input[],
                    const long double y_input[], int samples, int lags);
*/

              _PRAGMA_LINKAGE(_crosscohf)
   float *crosscohf(float output[],
                    const float x_input[],
                    const float y_input[], int samples, int lags);

   long double *crosscohd(long double output[],
                    const long double x_input[],
                    const long double y_input[], int samples, int lags);

#if defined(__DOUBLES_ARE_FLOATS__)
#define crosscoh(_z,_x,_y,_n,_l) ((void *) crosscohf((float *) _z, \
                                                     (float *) _x, \
                                                     (float *) _y,_n,_l))
#else
#define crosscoh(_z,_x,_y,_n,_l) ((void *) crosscohd((long double *) _z, \
                                                     (long double *) _x, \
                                                     (long double *) _y,_n,_l))
#endif


/* ************************* crosscorr ************************
   float *crosscorrf(float output[],
                     const float x_input[],
                     const float y_input[], int samples, int lags);

   double *crosscorr(double output[],
                     const double x_input[],
                     const double y_input[], int samples, int lags);

   long double *crosscorrd(long double output[],
                     const long double x_input[],
                     const long double y_input[], int samples, int lags);
*/

              _PRAGMA_LINKAGE(_crosscorrf)
   float *crosscorrf(float output[],
                     const float x_input[],
                     const float y_input[], int samples, int lags);

   long double *crosscorrd(long double output[],
                     const long double x_input[],
                     const long double y_input[], int samples, int lags);

#if defined(__DOUBLES_ARE_FLOATS__)
#define crosscorr(_z,_x,_y,_n,_l) ((void *) crosscorrf((float *) _z, \
                                                       (float *) _x, \
                                                       (float *) _y,_n,_l))
#else
#define crosscorr(_z,_x,_y,_n,_l) ((void *) crosscorrd((long double *) _z, \
                                                       (long double *) _x, \
                                                       (long double *) _y,_n,_l))
#endif


/* ************************* histogram ************************
   int *histogram(int output[],
                  const int input[],
                  int out_length, int samples, int bin_size);
*/

          /* --- Prototype(s) for histogram --- */

#if defined(__NO_BUILTIN)

   int *histogram(int output[],
                  const int input[],
                  int out_length, int samples, int bin_size);

#else

_PROTOTYPE_histogram(DD,int __dm *, const int __dm *, int, int, int);
_PROTOTYPE_histogram(DP,int __dm *, const int __pm *, int, int, int);
_PROTOTYPE_histogram(PD,int __pm *, const int __dm *, int, int, int);
_PROTOTYPE_histogram(PP,int __pm *, const int __pm *, int, int, int);

#define histogram(_z,_x,_l,_n,_b) __adi_generic("__histogram",_z,_x) \
                                                (_z, _x, _l, _n, _b)
#endif


/* ********************* mean , rms , var *********************
   float       meanf(const float       input[], int samples);
   double      mean (const double      input[], int samples);
   long double meand(const long double input[], int samples);

   float       rmsf(const float       input[], int samples);
   double      rms (const double      input[], int samples);
   long double rmsd(const long double input[], int samples);

   float       varf(const float       input[], int samples);
   double      var (const double      input[], int samples);
   long double vard(const long double input[], int samples);
*/

          /* --- Prototype(s) for meanf, rmsf, and varf --- */

#if defined(__NO_BUILTIN)

              _PRAGMA_LINKAGE(_meanf)
   float meanf(const float *_input, int _samples);

              _PRAGMA_LINKAGE(_rmsf)
   float rmsf(const float *_input, int _samples);

              _PRAGMA_LINKAGE(_varf)
   float varf(const float *_input, int _samples);

#else

_PROTOTYPE_meanf(float,D,const float __dm *, int);
_PROTOTYPE_meanf(float,P,const float __pm *, int);

_PROTOTYPE_rmsf(float,D,const float __dm *, int);
_PROTOTYPE_rmsf(float,P,const float __pm *, int);

_PROTOTYPE_varf(float,D,const float __dm *, int);
_PROTOTYPE_varf(float,P,const float __pm *, int);

#define  meanf(_x,_n) __adi_generic("__meanf",_x)(_x, _n)
#define  rmsf(_x,_n)  __adi_generic("__rmsf",_x)(_x, _n)
#define  varf(_x,_n)  __adi_generic("__varf",_x)(_x, _n)

#endif

          /* --- Prototype for meand, rmsd, and vard --- */

   long double meand(const long double *_input, int _samples);
   long double rmsd (const long double *_input, int _samples);
   long double vard (const long double *_input, int _samples);

          /* --- Prototype(s) for mean, rms, and var --- */

#if defined(__DOUBLES_ARE_FLOATS__)
#define  mean(_x,_n)  meanf((float*) _x, _n)
#define  rms(_x,_n)   rmsf((float*) _x, _n)
#define  var(_x,_n)   varf((float*) _x, _n)
#else
#define  mean(_x,_n)  meand((long double*) _x, _n)
#define  rms(_x,_n)   rmsd((long double*) _x, _n)
#define  var(_x,_n)   vard((long double*) _x, _n)
#endif


/* ***********************  zero_cross ************************
   int zero_crossf(const float       input[], int samples);
   int zero_cross (const double      input[], int samples);
   int zero_crossd(const long double input[], int samples);
*/

          /* --- Prototype(s) for zero_crossf --- */

#if defined(__NO_BUILTIN)

   int zero_crossf(const float *_input, int _samples);

#else

_PROTOTYPE_zero_crossf(D,const float __dm *, int);
_PROTOTYPE_zero_crossf(P,const float __pm *, int);

#define  zero_crossf(_x,_n)  __adi_generic("__zero_crossf",_x)(_x, _n)

#endif

          /* --- Prototype for zero_crossd --- */

   int zero_crossd(const long double *_input, int _samples);

          /* --- Prototype(s) for zero_cross --- */

#if defined(__DOUBLES_ARE_FLOATS__)
#define  zero_cross(_x,_n)   zero_crossf((float*) _x, _n)
#else
#define  zero_cross(_x,_n)   zero_crossd((long double*) _x, _n)
#endif


#if defined(__cplusplus)
} /* extern "C" */
#endif

#endif /* !__2116x__ || !__2116x_REL6_0__ */

#endif /* __STATS_DEFINED */
