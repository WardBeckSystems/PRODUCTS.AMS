/************************************************************************
 *
 * math.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.12 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* math.h */
#endif

#ifndef __MATH_DEFINED
#define __MATH_DEFINED

/* Analog extensions to math.h are located in
 * a platform specific include file.
 * Use the compile option -D__NO_ANSI_EXTENSIONS__
 * to exclude any such extensions.
 */
#if !defined( __NO_ANSI_EXTENSIONS__ )
#if defined ( __ADSP21000__ )

#include <math_21xxx.h>

#endif    /* __ADSP21000__          */
#endif    /* __NO_ANSI_EXTENSIONS__ */


#ifndef HUGE_VAL
#ifdef __DOUBLES_ARE_FLOATS__
#define HUGE_VAL    (3.402823466e+38F)
#else
#define HUGE_VAL    (1.797693134862315708e+308L)
#endif
#endif

#if defined(__cplusplus)
extern "C" {
#endif

/* ========== FLOAT - Single Precision Functions ==================== */

       float   acosf(float);
       float   asinf(float);
       float   atanf(float);
       float   atan2f(float, float);
       float   cosf(float);
       float   sinf(float);
       float   tanf(float);
       float   coshf(float);
       float   sinhf(float);
       float   tanhf(float);
       float   expf(float);
       float   ldexpf(float, int);
       float   logf(float);
       float   log10f(float);

       float   __frexpfD(float, int __dm *);
       float   __frexpfP(float, int __pm *);

#if defined(__cplusplus)
}   /* extern "C" */
extern "C++" {

       __inline float frexpf(float _a, int __dm * _b)
       {
           return __frexpfD(_a, _b);
       }

       __inline float frexpf(float _a, int __pm * _b)
       {
           return __frexpfP(_a, _b);
       }

}
extern "C" {
#else

       float   frexpf(float, int *);
#define        frexpf(_a, _b) __adi_generic("__frexpf", _b)(_a, _b)

#endif

       float   __modffD(float, float __dm *);
       float   __modffP(float, float __pm *);

#if defined(__cplusplus)
}   /* extern "C" */
extern "C++" {

       __inline float modff(float _a, float __dm * _b)
       {
           return  __modffD(_a, _b);
       }

       __inline float modff(float _a, float __pm * _b)
       {
           return  __modffP(_a, _b);
       }
}
extern "C" {
#else

       float   modff(float, float *);
#define        modff(_a, _b)  __adi_generic("__modff", _b)(_a, _b)

#endif

       float   powf(float, float);
       float   sqrtf(float);
       float   ceilf(float);

#if !defined(__NO_BUILTIN)
#define fabsf  __builtin_fabsf
#else
       float   fabsf(float);
#endif

       float   floorf(float);
       float   fmodf(float, float);



/* ========== LONG DOUBLE - Double Precision Functions ============== */

                                  _Pragma("linkage_name _acos")
       long double acosd(long double);
                                  _Pragma("linkage_name _asin")
       long double asind(long double);
                                  _Pragma("linkage_name _atan")
       long double atand(long double);
                                  _Pragma("linkage_name _atan2")
       long double atan2d(long double, long double);
                                  _Pragma("linkage_name _cos")
       long double cosd(long double);
                                  _Pragma("linkage_name _sin")
       long double sind(long double);
                                  _Pragma("linkage_name _tan")
       long double tand(long double);
                                  _Pragma("linkage_name _cosh")
       long double coshd(long double);
                                  _Pragma("linkage_name _sinh")
       long double sinhd(long double);
                                  _Pragma("linkage_name _tanh")
       long double tanhd(long double);
                                  _Pragma("linkage_name _exp")
       long double expd(long double);
                                  _Pragma("linkage_name _ldexp")
       long double ldexpd(long double, int);
                                  _Pragma("linkage_name _log")
       long double logd(long double);
                                  _Pragma("linkage_name _log10")
       long double log10d(long double);

                                  _Pragma("linkage_name ___frexpD")
       long double __frexpdD(long double, int __dm *);
                                  _Pragma("linkage_name ___frexpP")
       long double __frexpdP(long double, int __pm *);

#if defined(__cplusplus)
}   /* extern "C" */
extern "C++" {

       __inline long double frexpd(long double _a, int __dm * _b)
       {
           return  __frexpdD(_a, _b);
       }

       __inline long double frexpd(long double _a, int __pm * _b)
       {
           return  __frexpdP(_a, _b);
       }

}
extern "C" {
#else

                                  _Pragma("linkage_name _frexp")
       long double frexpd(long double, int *);

#define            frexpd(_a, _b)  __adi_generic("__frexpd", _b)(_a, _b)

#endif

                                  _Pragma("linkage_name ___modfD")
       long double __modfdD(long double, long double __dm *);
                                  _Pragma("linkage_name ___modfP")
       long double __modfdP(long double, long double __pm *);

#if defined(__cplusplus)
}   /* extern "C" */
extern "C++" {

       __inline long double  modfd(long double _a, long double __dm * _b)
       {
           return  __modfdD(_a, _b);
       }

       __inline long double  modfd(long double _a, long double __pm * _b)
       {
           return  __modfdP(_a, _b);
       }

}
extern "C" {
#else

                                  _Pragma("linkage_name _modf")
       long double modfd(long double, long double *);

#define            modfd(_a, _b)  __adi_generic("__modfd", _b)(_a, _b)

#endif

                                  _Pragma("linkage_name _pow")
       long double powd(long double, long double);
                                  _Pragma("linkage_name _sqrt")
       long double sqrtd(long double);
                                  _Pragma("linkage_name _ceil")
       long double ceild(long double);
                                  _Pragma("linkage_name _fabs")
       long double fabsd(long double);
                                  _Pragma("linkage_name _floor")
       long double floord(long double);
                                  _Pragma("linkage_name _fmod")
       long double fmodd(long double, long double);




/* ========== DOUBLE - Single / Double Precision Functions ========== */

#if !defined(__cplusplus)

#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _acosf")
#endif
       double acos(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _asinf")
#endif
       double asin(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _atanf")
#endif
       double atan(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _atan2f")
#endif
       double atan2(double, double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _cosf")
#endif
       double cos(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _sinf")
#endif
       double sin(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _tanf")
#endif
       double tan(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _coshf")
#endif
       double cosh(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _sinhf")
#endif
       double sinh(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _tanhf")
#endif
       double tanh(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _expf")
#endif
       double exp(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _ldexpf")
#endif
       double ldexp(double, int);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _logf")
#endif
       double log(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _log10f")
#endif
       double log10(double);

#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _frexpf")
       double frexp(double, int *);
                 _Pragma("linkage_name ___frexpfD")
       double __frexpD(double, int __dm *);
                 _Pragma("linkage_name ___frexpfP")
       double __frexpP(double, int __pm *);
#else
       double frexp(double, int *);
       double __frexpD(double, int __dm *);
       double __frexpP(double, int __pm *);
#endif
#define       frexp(_a, _b)  __adi_generic("__frexp", _b)(_a, _b)

#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _modff")
       double modf(double, double *);
                 _Pragma("linkage_name ___modffD")
       double __modfD(double, double __dm *);
                 _Pragma("linkage_name ___modffP")
       double __modfP(double, double __pm *);
#else
       double modf(double, double *);
       double __modfD(double, double __dm *);
       double __modfP(double, double __pm *);
#endif
#define       modf(_a, _b)  __adi_generic("__modf", _b)(_a, _b)

#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _powf")
#endif
       double pow(double, double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _sqrtf")
#endif
       double sqrt(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _ceilf")
#endif
       double ceil(double);

#if !defined(__cplusplus)
#if defined(__DOUBLES_ARE_FLOATS__)
#if !defined(__NO_BUILTIN)
#define fabs __builtin_fabsf
#else
                 _Pragma("linkage_name _fabsf")
       double fabs(double);
#endif /*__NO_BUILTIN*/
#else  /*__DOUBLES_ARE_FLOATS__*/
       double fabs(double);
#endif /*__DOUBLES_ARE_FLOATS__*/
#endif /*__cplusplus*/

#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _floorf")
#endif
       double floor(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name _fmodf")
#endif
       double fmod(double, double);


#else      /* defined(__cplusplus) */
}          /* extern "C" */
extern "C++" {

       __inline float acos(float _a)
       {
           return  acosf(_a);
       
       }
       __inline long double  acos(long double _a)
       {
           return  acosd(_a);

       }
       __inline double  acos(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  acosf(_a);
#else
           return  acosd(_a);
#endif
       }

       __inline float asin(float _a)
       {
           return  asinf(_a);

       }
       __inline long double  asin(long double _a)
       {
           return  asind(_a);

       }
       __inline double  asin(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  asinf(_a);
#else
           return  asind(_a);
#endif
       }

       __inline float atan(float _a)
       {
           return  atanf(_a);

       }
       __inline long double  atan(long double _a)
       {
           return  atand(_a);

       }
       __inline double  atan(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  atanf(_a);
#else
           return  atand(_a);
#endif
       }

       __inline float atan2(float _b, float _a)
       {
           return  atan2f(_b,_a);

       }
       __inline long double  atan2(long double _b, long double _a)
       {
           return  atan2d(_b,_a);

       }
       __inline double  atan2(double _b, double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  atan2f(_b,_a);
#else
           return  atan2d(_b,_a);
#endif
       }

       __inline float cos(float _a)
       {
           return  cosf(_a);

       }
       __inline long double  cos(long double _a)
       {
           return  cosd(_a);

       }
       __inline double  cos(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  cosf(_a);
#else
           return  cosd(_a);
#endif
       }

       __inline float sin(float _a)
       {
           return  sinf(_a);

       }
       __inline long double  sin(long double _a)
       {
           return  sind(_a);

       }
       __inline double  sin(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  sinf(_a);
#else
           return  sind(_a);
#endif
       }

       __inline float tan(float _a)
       {
           return  tanf(_a);

       }
       __inline long double  tan(long double _a)
       {
           return  tand(_a);

       }
       __inline double  tan(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  tanf(_a);
#else
           return  tand(_a);
#endif
       }

       __inline float cosh(float _a)
       {
           return  coshf(_a);

       }
       __inline long double  cosh(long double _a)
       {
           return  coshd(_a);

       }
       __inline double  cosh(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  coshf(_a);
#else
           return  coshd(_a);
#endif
       }

       __inline float sinh(float _a)
       {
           return  sinhf(_a);

       }
       __inline long double  sinh(long double _a)
       {
           return  sinhd(_a);

       }
       __inline double  sinh(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  sinhf(_a);
#else
           return  sinhd(_a);
#endif
       }

       __inline float tanh(float _a)
       {
           return  tanhf(_a);

       }
       __inline long double  tanh(long double _a)
       {
           return  tanhd(_a);

       }
       __inline double  tanh(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  tanhf(_a);
#else
           return  tanhd(_a);
#endif
       }

       __inline float exp(float _a)
       {
           return  expf(_a);

       }
       __inline long double  exp(long double _a)
       {
           return  expd(_a);

       }
       __inline double  exp(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  expf(_a);
#else
           return  expd(_a);
#endif
       }

       __inline float ldexp(float _a, int _b)
       {
           return  ldexpf(_a,_b);

       }
       __inline long double  ldexp(long double _a, int _b)
       {
           return  ldexpd(_a,_b);

       }
       __inline double  ldexp(double _a, int _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  ldexpf(_a,_b);
#else
           return  ldexpd(_a,_b);
#endif
       }

       __inline float log(float _a)
       {
           return  logf(_a);

       }
       __inline long double  log(long double _a)
       {
           return  logd(_a);

       }
       __inline double  log(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  logf(_a);
#else
           return  logd(_a);
#endif
       }

       __inline float log10(float _a)
       {
           return  log10f(_a);

       }
       __inline long double  log10(long double _a)
       {
           return  log10d(_a);

       }
       __inline double  log10(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  log10f(_a);
#else
           return  log10d(_a);
#endif
       }

       __inline float frexp(float _a, int __dm * _b)
       {
           return  __frexpfD(_a, _b);
       }
       __inline float frexp(float _a, int __pm * _b)
       {
           return  __frexpfP(_a, _b);
       }
       __inline long double frexp(long double _a, int __dm * _b)
       {
           return  __frexpdD(_a, _b);
       }
       __inline long double frexp(long double _a, int __pm * _b)
       {
           return  __frexpdP(_a, _b);
       }
       __inline double frexp(double _a, int __dm * _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  __frexpfD(_a, _b);
#else
           return  __frexpdD(_a, _b);
#endif
       }
       __inline double frexp(double _a, int __pm * _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  __frexpfP(_a, _b);
#else
           return  __frexpdP(_a, _b);
#endif
       }

       __inline float modf(float _a, float __dm * _b)
       {
           return  __modffD(_a, _b);
       }
       __inline float modf(float _a, float __pm * _b)
       {
           return  __modffP(_a, _b);
       }
       __inline long double modf(long double _a, long double __dm * _b)
       {
           return  __modfdD(_a, _b);
       }
       __inline long double modf(long double _a, long double __pm * _b)
       {
           return  __modfdP(_a, _b);
       }

#if defined(__DOUBLES_ARE_FLOATS__)
                 _Pragma("linkage_name ___modffD")
       double __modfD(double, double __dm *);
                 _Pragma("linkage_name ___modffP")
       double __modfP(double, double __pm *);
#else
                 _Pragma("linkage_name ___modfD")
       double __modfD(double, double __dm *);
                 _Pragma("linkage_name ___modfP")
       double __modfP(double, double __pm *);
#endif
       __inline double modf(double _a, double __dm * _b)
       {
           return  __modfD(_a, _b);
       }
       __inline double modf(double _a, double __pm * _b)
       {
           return  __modfP(_a, _b);
       }

       __inline float pow(float _b, float _a)
       {
           return  powf(_b,_a);

       }
       __inline long double  pow(long double _b, long double _a)
       {
           return  powd(_b,_a);

       }
       __inline double  pow(double _b, double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  powf(_b,_a);
#else
           return  powd(_b,_a);
#endif
       }

       __inline float sqrt(float _a)
       {
           return  sqrtf(_a);

       }
       __inline long double  sqrt(long double _a)
       {
           return  sqrtd(_a);

       }
       __inline double  sqrt(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  sqrtf(_a);
#else
           return  sqrtd(_a);
#endif
       }

       __inline float ceil(float _a)
       {
           return  ceilf(_a);

       }
       __inline long double  ceil(long double _a)
       {
           return  ceild(_a);

       }
       __inline double  ceil(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  ceilf(_a);
#else
           return  ceild(_a);
#endif
       }

       __inline float fabs(float _a)
       {
           return  fabsf(_a);

       }
       __inline long double  fabs(long double _a)
       {
           return  fabsd(_a);

       }
       __inline double  fabs(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  fabsf(_a);
#else
           return  fabsd(_a);
#endif
       }

       __inline float floor(float _a)
       {
           return  floorf(_a);

       }
       __inline long double  floor(long double _a)
       {
           return  floord(_a);

       }
       __inline double  floor(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  floorf(_a);
#else
           return  floord(_a);
#endif
       }

       __inline float fmod(float _b, float _a)
       {
           return  fmodf(_b,_a);

       }
       __inline long double  fmod(long double _b, long double _a)
       {
           return  fmodd(_b,_a);

       }
       __inline double  fmod(double _b, double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  fmodf(_b,_a);
#else
           return  fmodd(_b,_a);
#endif
       }

}          /* extern "C++" */
#endif     /* defined(__cplusplus) */

#endif     /* __MATH_DEFINED */
