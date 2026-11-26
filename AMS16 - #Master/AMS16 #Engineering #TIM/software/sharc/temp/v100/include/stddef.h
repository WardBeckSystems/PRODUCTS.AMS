/************************************************************************
 *
 * stddef.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* stddef.h */
#endif

#ifndef __STDDEF_DEFINED
#define __STDDEF_DEFINED

#ifndef NULL
# if defined(__cplusplus) 
#  define NULL	0
# else
#  define NULL	((void *)0)
# endif
#endif

#ifndef __PTRDIFF_T_DEFINED
#define __PTRDIFF_T_DEFINED
typedef int ptrdiff_t;
#endif

#ifndef __SIZE_T_DEFINED
#define __SIZE_T_DEFINED
typedef long unsigned int size_t;
#endif

#ifndef __WCHAR_T_DEFINED
#define __WCHAR_T_DEFINED
typedef int wchar_t;
#endif

#if defined(__cplusplus) 
extern "C" {
#endif

#define offsetof(s,m) ((size_t)&(((s *)(void *)0)->m))

#if defined(__cplusplus) 
}
#endif

#endif
