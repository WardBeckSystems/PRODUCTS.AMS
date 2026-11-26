/************************************************************************
 *
 * errno.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * (c) Copyright 1992-2001 by P.J. Plauger.  ALL RIGHTS RESERVED.
 * $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* errno.h */
#endif

/* errno.h standard header */
#ifndef _ERRNO
#define _ERRNO
#ifndef _YVALS
 #include <yvals.h>
#endif
_C_STD_BEGIN

		/* ERROR CODES */
#define EDOM	_EDOM
#define ERANGE	_ERANGE
#define EFPOS	_EFPOS
#define EILSEQ	_EILSEQ
	/* ADD YOURS HERE */
#define _NERR	_ERRMAX	/* one more than last code */

		/* DECLARATIONS */
_C_LIB_DECL
#if !defined(_ADI_THREADS) && !defined(_OSE_THREADS)

  extern int _TLS_QUAL errno;

#else /* !_ADI_THREADS  && !_OSE_THREADS */

#ifdef  _USING_DINKUM_C_LIBRARY 
  extern int* _Geterrno(void);
  #define errno (*(_Geterrno()))
#else
  extern int* ___errno(void);
  #define errno (*(___errno()))
#endif

#endif /* !_ADI_THREADS  && !_OSE_THREADS */

_END_C_LIB_DECL
_C_STD_END

#ifdef _STD_USING
using std::errno;
#endif /* _STD_USING */

#endif /* _ERRNO */

/*
 * Copyright (c) 1992-2001 by P.J. Plauger.  ALL RIGHTS RESERVED.
 * Consult your license regarding permissions and restrictions.
 * V3.10:1134 
 */
