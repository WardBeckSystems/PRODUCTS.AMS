/************************************************************************
 *
 * math_21xxx.h
 *
 * (c) Copyright 2003-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.11 $
 ************************************************************************/

/*
   This include file contains all ADSP 21xxx specific
   Analog extensions to the ANSI include file math.h.

   This file is included by math.h by default.
   To disable the extensions, compile with the option:
        -D__NO_ANSI_EXTENSIONS__
 */

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* math_21xxx.h */
#endif

#ifndef  MATH_21XXX_H
#define  MATH_21XXX_H

#if defined(__cplusplus)
extern "C" {
#endif

/* -----------------------------------------------------------------------
    ALOG / ALOG10
   -----------------------------------------------------------------------
         float alogf(float);
         float alog10f(float);

         double alog(double);
         double alog10(double);

         long double alogd(long double);
         long double alog10d(long double);
   -------------------------------------------------------------------- */
   float alogf(float);
   float alog10f(float);

   long double alogd(long double);
   long double alog10d(long double);

#if !defined(__cplusplus)
#if defined(__DOUBLES_ARE_FLOATS__)
                _Pragma("linkage_name _alogf")
#else
                _Pragma("linkage_name _alogd")
#endif
   double alog(double);

#if defined(__DOUBLES_ARE_FLOATS__)
                _Pragma("linkage_name _alog10f")
#else
                _Pragma("linkage_name _alog10d")
#endif
   double alog10(double);

#endif      /* !defined(__cplusplus) */
/* -----------------------------------------------------------------------
         float   cotf(float);
         float   rsqrtf(float);

         double cot(double);
         double rsqrt(double);

         long double cotd(long double);
         long double rsqrtd(long double);
   -------------------------------------------------------------------- */
       float   cotf(float);
       float   rsqrtf(float);

                _Pragma("linkage_name _cot")
       long double cotd(long double);
                _Pragma("linkage_name _rsqrt")
       long double rsqrtd(long double);

#if !defined(__cplusplus)
#if defined(__DOUBLES_ARE_FLOATS__)
                _Pragma("linkage_name _cotf")
#endif
       double cot(double);
#if defined(__DOUBLES_ARE_FLOATS__)
                _Pragma("linkage_name _rsqrtf")
#endif
       double rsqrt(double);

#endif      /* !defined(__cplusplus) */
/* -----------------------------------------------------------------------
    ISINF / ISNAN
   -----------------------------------------------------------------------
         int isinff(float);
         int isnanf(float);

         int isinfd(long double);
         int isnand(long double);
   -------------------------------------------------------------------- */
   int isinff(float);
   int isnanf(float);

                _Pragma("linkage_name _isinf")
   int isinfd(long double);
                _Pragma("linkage_name _isnan")
   int isnand(long double);

#if !defined(__cplusplus)
#if defined(__DOUBLES_ARE_FLOATS__)
                _Pragma("linkage_name _isinff")
#endif
   int isinf(double);

#if defined(__DOUBLES_ARE_FLOATS__)
                _Pragma("linkage_name _isnanf")
#endif
   int isnan(double);

#endif      /* !defined(__cplusplus) */
/* -----------------------------------------------------------------------

   -----------------------------------------------------------------------
         float favgf(float, float);
         float fclipf(float, float);
         float fmaxf(float, float);
         float fminf(float, float);
         float copysignf(float, float);
         float fsignf(float, float);

         long double favgd( long double, long double );
         long double fclipd( long double, long double );
         long double fmaxd( long double, long double );
         long double fmind( long double, long double );
         long double copysignd( long double, long double );
         long double fsignd( long double, long double );
   -------------------------------------------------------------------- */
#if !defined(__NO_BUILTIN)
#define  favgf        __builtin_favgf
#define  fclipf       __builtin_fclipf
#define  conv_fix     __builtin_conv_fix
#define  fmaxf        __builtin_fmaxf
#define  fminf        __builtin_fminf
#define  copysignf    __builtin_copysignf
#define  fsignf       __builtin_fsignf

#else
   float favgf(float, float);
   float fclipf(float, float);
   float fmaxf(float, float);
   float fminf(float, float);
   float copysignf(float, float);
   float fsignf(float, float);

#endif /* __NO_BUILTIN */

                _Pragma("linkage_name _favg")
   long double favgd( long double, long double );
                _Pragma("linkage_name _fclip")
   long double fclipd( long double, long double );
                _Pragma("linkage_name _fmax")
   long double fmaxd( long double, long double );
                _Pragma("linkage_name _fmin")
   long double fmind( long double, long double );
                _Pragma("linkage_name _copysign")
   long double copysignd( long double, long double );
                _Pragma("linkage_name _copysign")
   long double fsignd( long double, long double );

   int   conv_fix(float);

#if !defined(__cplusplus)
#if defined(__DOUBLES_ARE_FLOATS__)
#if !defined(__NO_BUILTIN)
#define favg    __builtin_favgf
#else
                _Pragma("linkage_name _favgf")
   double favg(double, double);
#endif
#else
   double favg(double, double);
#endif

#if defined(__DOUBLES_ARE_FLOATS__)
#if !defined(__NO_BUILTIN)
#define fclip   __builtin_fclipf
#else
                _Pragma("linkage_name _fclipf")
   double fclip(double, double);
#endif
#else
   double fclip(double, double);
#endif

#if defined(__DOUBLES_ARE_FLOATS__)
#if !defined(__NO_BUILTIN)
#define fmax    __builtin_fmaxf
#else
                _Pragma("linkage_name _fmaxf")
   double fmax(double, double);
#endif
#else
   double fmax(double, double);
#endif

#if defined(__DOUBLES_ARE_FLOATS__)
#if !defined(__NO_BUILTIN)
#define fmin    __builtin_fminf
#else
                _Pragma("linkage_name _fminf")
   double fmin(double, double);
#endif
#else
   double fmin(double, double);
#endif

#if defined(__DOUBLES_ARE_FLOATS__)
#if !defined(__NO_BUILTIN)
#define copysign __builtin_copysignf
#else
                _Pragma("linkage_name _copysignf")
   double copysign(double, double);
#endif
#else
   double copysign(double, double);
#endif

#if defined(__DOUBLES_ARE_FLOATS__)
#if !defined(__NO_BUILTIN)
#define fsign   __builtin_fsignf
#else
                _Pragma("linkage_name _fsignf")
   double fsign(double, double);
#endif
#else
                _Pragma("linkage_name _copysign")
   double fsign(double, double);
#endif

#endif      /* !defined(__cplusplus) */

/* -----------------------------------------------------------------------
    C++ - Overloading for type double
   ---------------------------------------------------------------------*/

#if defined(__cplusplus)
}          /* extern "C" */
extern "C++" {

       __inline float alog(float _a)
       {
           return  alogf(_a);

       }
       __inline long double  alog(long double _a)
       {
           return  alogd(_a);

       }
       __inline double  alog(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  alogf(_a);
#else
           return  alogd(_a);
#endif
       }

       __inline float alog10(float _a)
       {
           return  alog10f(_a);

       }
       __inline long double  alog10(long double _a)
       {
           return  alog10d(_a);

       }
       __inline double  alog10(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  alog10f(_a);
#else
           return  alog10d(_a);
#endif
       }

       __inline float cot(float _a)
       {
           return  cotf(_a);

       }
       __inline long double  cot(long double _a)
       {
           return  cotd(_a);

       }
       __inline double  cot(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  cotf(_a);
#else
           return  cotd(_a);
#endif
       }

       __inline float rsqrt(float _a)
       {
           return  rsqrtf(_a);

       }
       __inline long double  rsqrt(long double _a)
       {
           return  rsqrtd(_a);

       }
       __inline double  rsqrt(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  rsqrtf(_a);
#else
           return  rsqrtd(_a);
#endif
       }

       __inline int isinf(float _a)
       {
           return  isinff(_a);

       }
       __inline int isinf(long double _a)
       {
           return  isinfd(_a);

       }
       __inline int isinf(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  isinff(_a);
#else
           return  isinfd(_a);
#endif
       }

       __inline int isnan(float _a)
       {
           return  isnanf(_a);

       }
       __inline int isnan(long double _a)
       {
           return  isnand(_a);

       }
       __inline int isnan(double _a)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  isnanf(_a);
#else
           return  isnand(_a);
#endif
       }

       __inline float favg(float _a, float _b)
       {
           return  favgf(_a,_b);

       }
       __inline long double  favg(long double _a, long double _b)
       {
           return  favgd(_a,_b);

       }
       __inline double  favg(double _a, double _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  favgf(_a,_b);
#else
           return  favgd(_a,_b);
#endif
       }

       __inline float fclip(float _a, float _b)
       {
           return  fclipf(_a,_b);

       }
       __inline long double  fclip(long double _a, long double _b)
       {
           return  fclipd(_a,_b);

       }
       __inline double  fclip(double _a, double _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  fclipf(_a,_b);
#else
           return  fclipd(_a,_b);
#endif
       }

       __inline float fmax(float _a, float _b)
       {
           return  fmaxf(_a,_b);

       }
       __inline long double  fmax(long double _a, long double _b)
       {
           return  fmaxd(_a,_b);

       }
       __inline double  fmax(double _a, double _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  fmaxf(_a,_b);
#else
           return  fmaxd(_a,_b);
#endif
       }

       __inline float fmin(float _a, float _b)
       {
           return  fminf(_a,_b);

       }
       __inline long double  fmin(long double _a, long double _b)
       {
           return  fmind(_a,_b);

       }
       __inline double  fmin(double _a, double _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  fminf(_a,_b);
#else
           return  fmind(_a,_b);
#endif
       }

       __inline float copysign(float _a, float _b)
       {
           return  copysignf(_a,_b);

       }
       __inline long double  copysign(long double _a, long double _b)
       {
           return  copysignd(_a,_b);

       }
       __inline double  copysign(double _a, double _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  copysignf(_a,_b);
#else
           return  copysignd(_a,_b);
#endif
       }

       __inline float fsign(float _a, float _b)
       {
           return  fsignf(_a,_b);

       }
       __inline long double  fsign(long double _a, long double _b)
       {
           return  fsignd(_a,_b);

       }
       __inline double  fsign(double _a, double _b)
       {
#if defined(__DOUBLES_ARE_FLOATS__)
           return  fsignf(_a,_b);
#else
           return  fsignd(_a,_b);
#endif
       }

}          /* extern "C++" */
#endif     /* defined(__cplusplus) */

#endif   /* MATH_21XXX_H */
