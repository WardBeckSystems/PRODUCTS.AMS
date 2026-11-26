/************************************************************************
 *
 * ctype.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* ctype.h */
#endif

#ifndef __CTYPE_DEFINED
#define __CTYPE_DEFINED

#if defined(__cplusplus) 
extern "C" {
#endif

int	isdigit(int _c);
int	isalpha(int _c);
int	isupper(int _c);
int	islower(int _c);
int	isxdigit(int _c);
int	isspace(int _c);
int	isalnum(int _c);
int	isprint(int _c);
int	isgraph(int _c);
int	ispunct(int _c);
int	iscntrl(int _c);
int	toupper(int _c);
int	tolower(int _c);

#if defined(__cplusplus) 
}
#endif

#endif


