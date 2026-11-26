/************************************************************************
 *
 * limits.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

/* Integral type limits  */

#ifndef __LIMITS_DEFINED
#define __LIMITS_DEFINED

#define	CHAR_BIT	32	
#define	SCHAR_MIN	(-2147483647 -1)
#define	SCHAR_MAX	2147483647
#define	UCHAR_MAX	4294967295u

#define	CHAR_MIN	SCHAR_MIN
#define	CHAR_MAX	SCHAR_MAX

#define	MB_LEN_MAX	1

#define	SHRT_MIN	SCHAR_MIN	
#define	SHRT_MAX	SCHAR_MAX
#define	USHRT_MAX	UCHAR_MAX

#define	INT_MIN		SHRT_MIN
#define	INT_MAX		SHRT_MAX
#define	UINT_MAX	USHRT_MAX

#define	LONG_MIN	INT_MIN
#define	LONG_MAX	INT_MAX
#define	ULONG_MAX	UINT_MAX

#endif
