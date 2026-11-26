/************************************************************************
 *
 * ymath.h
 *
 * (c) Copyright 2002-2004 Analog Devices, Inc.  All rights reserved.
 * (c) Copyright 1992-2001 by P.J. Plauger.  ALL RIGHTS RESERVED.
 * $Revision: 1.11 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* ymath.h */
#endif

/* ymath.h internal header */

#ifndef _YMATH
#define _YMATH
#include <yvals.h>
_C_STD_BEGIN
_C_LIB_DECL

		/* MACROS FOR _Dtest RETURN (0 => ZERO) */
#define _DENORM         (-2)   /* C9X only */
#define _FINITE         (-1)
#define _INFCODE        1
#define _NANCODE        2

		/* MACROS FOR _Feraise ARGUMENT */
#define _FE_DIVBYZERO   0x04
#define _FE_INEXACT     0x20
#define _FE_INVALID     0x01
#define _FE_OVERFLOW    0x08
#define _FE_UNDERFLOW   0x10

		/* TYPE DEFINITIONS */
typedef union
	{	/* pun float types as integer array */
#if defined(__ADSP21000__) || defined(__ADSPTS__)
        unsigned int   _Word[2];
#else
	unsigned short _Word[8];
#endif
	float          _Float;
	double         _Double;
	long double    _Long_double;
	} _Dconst;

		/* ERROR REPORTING */
void _Feraise(int);

		/* double DECLARATIONS */
double _Cosh(double, double);
short  _Dtest(double *);
short  _Exp(double *, double, short);
double _Log(double, int);
double _Sin(double, unsigned int);
double _Sinh(double, double);

extern const _Dconst _Denorm, _Hugeval, _Inf,
	_Nan, _Snan;


		/* float DECLARATIONS */
float _FCosh(float, float);
short _FDtest(float *);
short _FExp(float *, float, short);
float _FLog(float, int);
float _FSin(float, unsigned int);
float _FSinh(float, float);

extern const _Dconst _FDenorm, _FInf, _FNan, _FSnan;


		/* long double DECLARATIONS */
long  double _LCosh(long double, long double);
short _LDtest(long double *);
short _LExp(long double *, long double, short);
long  double _LLog(long double, int);
long  double _LSin(long double, unsigned int);
long  double _LSinh(long double, long double);

extern const _Dconst _LDenorm, _LInf, _LNan, _LSnan;


		/* long double ADDITIONS TO math.h NEEDED FOR complex */
long double (atan2l)(long double, long double);
long double (cosl)(long double);
long double (expl)(long double);
long double (ldexpl)(long double, int);
long double (logl)(long double);
long double (powl)(long double, long double);
long double (sinl)(long double);
long double (sqrtl)(long double);
long double (tanl)(long double);

		/* float ADDITIONS TO math.h NEEDED FOR complex */
float (atan2f)(float, float);
float (cosf)(float);
float (expf)(float);
float (ldexpf)(float, int);
float (logf)(float);
float (powf)(float, float);
float (sinf)(float);
float (sqrtf)(float);
float (tanf)(float);

_END_C_LIB_DECL
_C_STD_END
#endif /* _YMATH */

/*
 * Copyright (c) 1992-2001 by P.J. Plauger.  ALL RIGHTS RESERVED.
 * Consult your license regarding permissions and restrictions.
 * V3.10:1134 
 */
