/************************************************************************
 *
 * locale.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

/* This is the localization header file	*/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* locale.h */
#endif

#ifndef __LOCALE_DEFINED
#define __LOCALE_DEFINED

#ifndef __LCONV_DEFINED
#define __LCONV_DEFINED

struct lconv {
    char *decimal_point;
    char *thousands_sep;
    char *grouping;
    char *int_curr_symbol;
    char *currency_symbol;
    char *mon_decimal_point;
    char *mon_thousands_sep;
    char *mon_grouping;
    char *positive_sign;
    char *negative_sign;
    char int_frac_digits;
    char frac_digits;
    char p_cs_precedes;
    char p_sep_by_space;
    char n_cs_precedes;
    char n_sep_by_space;
    char p_sign_posn;
    char n_sign_posn;
};

#endif

#ifndef NULL
# if defined(__cplusplus) 
#  define NULL	0
# else
#  define NULL	((void *)0)
# endif
#endif

#define LC_ALL 0
#define LC_COLLATE 1
#define LC_CTYPE 2
#define LC_MONETARY 3
#define LC_NUMERIC 4
#define LC_TIME 5

#if defined(__cplusplus) 
extern "C" {
#endif

char *__setlocaleD(int category, const char __dm *locale);
char *__setlocaleP(int category, const char __pm *locale); 

#if defined(__cplusplus)
extern "C++" {

__inline char *setlocale(int category, const char __dm *locale)
{
  return __setlocaleD(category, locale);
}

#if 0
__inline char *setlocale(int category, const char __pm *locale)
{
  return __setlocaleP(category, locale);
} 
#endif

}
#else
char *setlocale(int category, const char *locale);
#if !defined(__NO_BUILTIN)
#define setlocale(a, b) __adi_generic("__setlocale", b)(a, b)
#endif
#endif /* __cplusplus */

struct lconv *localeconv(void);

#if defined(__cplusplus) 
}
#endif

#endif
