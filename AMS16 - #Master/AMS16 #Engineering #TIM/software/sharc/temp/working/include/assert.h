/************************************************************************
 *
 * assert.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * (c) Copyright 1994-1999 by P.J. Plauger.  ALL RIGHTS RESERVED.
 * $Revision: 1.10 $
 ************************************************************************/

#ifndef __NO_BUILTIN
#pragma system_header /* assert.h */
#endif

#ifndef _YVALS
 #include <yvals.h>
#endif
_C_STD_BEGIN

#undef assert	/* remove existing definition */

#ifdef NDEBUG
 #define assert(test)	((void)0)

#else	/* NDEBUG not defined */
_C_LIB_DECL
void __dbg_assert(char *, char *, unsigned);
_END_C_LIB_DECL

#define assert(exp) (void)( (exp) || (__dbg_assert(#exp, __FILE__, __LINE__), 0) )

#endif /* NDEBUG */

/*
 * Copyright (c) 1994-1999 by P.J. Plauger.  ALL RIGHTS RESERVED. 
 * Consult your license regarding permissions and restrictions.
V3.0:1134 */
