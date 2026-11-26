/************************************************************************
 *
 * yvals.h 
 *
 * (c) Copyright 2002-2004 Analog Devices, Inc.  All rights reserved.
 * (c) Copyright 1996-1999 by P.J. Plauger.  ALL RIGHTS RESERVED. 
 * Consult your license regarding permissions and restrictions.
 * $Revision: 1.12 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* yvals.h */
#endif

/*
** yvals.h for ADIDSP's version 3.1.0 library
*/

#ifndef _YVALS
#define _YVALS

/* 
** define target specific configurations
**   _HAS_EXCEPTIONS -- defined for try/throw logic
**   _USING_DINKUM_C_LIBRARY -- defined when target also uses Dinkum C library
**   _ADI_FLOAT_ENDIAN -- 0 for big endian, 3 for little endian floating-point
**   _ADI_SUPPORT_LONG_DOUBLE -- defined if long double type supported by target
**   _ADI_WCHART_UNSIGNED -- define to unsigned if wchar_t is unsigned
**   _ADI_ABRTNUM -- number of SIGABRT
**   _ADI_SIGMAX -- one more than last signal code
**   _ADI_TARG_INT16 -- define to 1 when target ints are 16-bit, zero otherwise
**   _ADI_TARG_MBMAX -- max multi-char bytes for target, to define MB_LEN_MAX
**   _ADI_ALIGNA -- storage alignment adjustment 
**   _ADI_BYTE_BITS -- bits per target byte
**   _Sizet -- size_t type
**   _Ptrdifft -- ptrdiff_t type
*/


# if defined(__ADSP21000__)
   /* configuration for Sharc and Hammerhead targets */

#ifdef __EXCEPTIONS
#  define _HAS_EXCEPTIONS                   
#endif  
#  define _ADI_FLOAT_ENDIAN                 0    
#  define _ADI_SUPPORT_LONG_DOUBLE          1
#  define _ADI_ABRTNUM                      32
#  define _ADI_SIGMAX                       39
#  define _ADI_TARG_INT16                   0
#  define _ADI_TARG_MBMAX                   2
#  define _ADI_ALIGNA                       1U
#  define _ADI_BYTE_BITS                    32

# elif defined(__ADSP21XX__)
   /* configuration for 218x and 219x targets */
#  define _ADI_FLOAT_ENDIAN                 0
#  define _ADI_TARG_INT16                   1
#  define _ADI_TARG_MBMAX                   1
#  define _ADI_BYTE_BITS                    16
   typedef int _Ptrdifft;
   typedef unsigned int _Sizet;
#  define _ADI_ALIGNA                       1U
#  if defined(__ADSP218X__)
#   define _ADI_ABRTNUM                     11
#   define _ADI_SIGMAX                      17
#  else
#   define _ADI_ABRTNUM                     16
#   define _ADI_SIGMAX                      22
#  endif

# elif defined(__ADSPBLACKFIN__)
   /* configuration for Blackfin targets */
#ifdef __EXCEPTIONS
#  define _HAS_EXCEPTIONS
#endif
#  define _USING_DINKUM_C_LIBRARY
#  define _ADI_FLOAT_ENDIAN                 1
#  define _ADI_WCHART_UNSIGNED              unsigned
#  define _ADI_ABRTNUM                      22
#  define _ADI_SIGMAX                       23
#  define _ADI_TARG_INT16                   0
#  define _ADI_TARG_MBMAX                   8
#  define _ADI_ALIGNA                       3U /* even-byte boundaries (2^^1) */
#  define _ADI_BYTE_BITS                    8

# elif defined(__ADSPTS__)
   /* configuration for Tigersharc targets */
#ifdef __EXCEPTIONS
#  define _HAS_EXCEPTIONS
#endif
#  define _ADI_FLOAT_ENDIAN                 3
#  define _ADI_SUPPORT_LONG_DOUBLE          1
#  define _ADI_ABRTNUM                      64
#  define _ADI_SIGMAX                       70
#  define _ADI_TARG_INT16                   0
#  define _ADI_ALIGNA                       1U
#  if defined(__TS_BYTE_ADDRESS)
#   define _ADI_TARG_MBMAX                  8
#   define _ADI_BYTE_BITS                   8
#  else
#   define _ADI_TARG_MBMAX                  2
#   define _ADI_BYTE_BITS                   32
#  endif

# else
#  error Unknown target
# endif
# if !defined(__ADSP21XX__)
   typedef long int _Ptrdifft;
   typedef long unsigned int _Sizet;
#endif

#ifndef __EDG_VERSION__
#  error __EDG_VERSION__ not defined??
#endif

/* 
** define common configuration macros
*/
# define _CPPLIB_VER                        310 /* library version */

/* # define _IS_EMBEDDED                        */
# define _HAS_STRICT_LINKAGE                

#if defined(__ADSP21000__) || defined(__ADSP21XX__)
# define _HAS_WCHAR_TYPE                    
#endif

/* # define _FILE_OP_LOCKS                        */  
/* # define _WIN32_C_LIB                          */

/* # define _HAS_ADDED_FLOAT_FUNCTIONS            */
/* # define _HAS_ADDED_LONG_DOUBLE_FUNCTIONS      */
# define _HAS_ARRAY_NEW                     
# define _HAS_BOOL_TYPE                     
/* # define _HAS_CONVENTIONAL_CLIB                */   
# define _HAS_DEFAULT_TEMPLATE_ARGS         
/* # define _HAS_ENUM_OVERLOADING                 */
# define _HAS_EXPLICIT                      
# define _HAS_MEMBER_TEMPLATES              
/* # define _HAS_PARTIAL_SPECIALIZATION           */
# define _HAS_PJP_CLIB                      

#ifdef __EXCEPTIONS
# define _HAS_PLACEMENT_DELETE
#endif

# define _HAS_SIGNED_CHAR                   
# define _HAS_STATIC_CONST_INIT             
# define _HAS_TEMPLATE_STATICS              
/* # define _HAS_TOLERANT_POINTER_OPERATOR        */
/* # define _HAS_TOLERANT_TEMPLATES               */
# define _HAS_TYPENAME                            

/*
** newest macros, some not used yet
**  _HAS_IMMUTABLE_SETS         -- if defined, to not permit alterable 
**                                             set elements
**  _HAS_TRADITIONAL_IOSTREAMS  -- if defined, to include old iostreams 
**                                             functions
**  _HAS_TRADITIONAL_ITERATORS  -- if defined, for vector/string pointer 
**                                             iterators
**  _HAS_TRADITIONAL_POS_TYPE   -- if not defined, for streampos same as 
**                                             streamoff
**  _HAS_TRADITIONAL_STL        -- if defined, to include old STL functions
*/
/* # define _HAS_C9X                              */
/* # define _USE_EXISTING_SYSTEM_NAMES            */  
# define _HAS_IMMUTABLE_SETS                  
# define _HAS_TRADITIONAL_IOSTREAMS        
/* # define _HAS_TRADITIONAL_ITERATORS            */
/* # define _HAS_TRADITIONAL_POS_TYPE             */
# define _HAS_TRADITIONAL_STL          

#if (defined(_HAS_C9X) && !defined(__cplusplus))     
# define _HAS_C9X_IMAGINARY_TYPE       
#endif

/* 
** Thread support
**  _MULTI_THREAD :- defined for multi-threaded library
**  _COMPILER_TLS :- defined if compiler supports 
**                   Thread-Local Storage(TLS) directly 
**  _TLS_QUAL     :- TLS qualifier, such as __declspec(thread), if any
*/
# ifdef _ADI_THREADS
#  define _MULTI_THREAD                     
# endif
/* # define _COMPILER_TLS                         */
# define _TLS_QUAL                             

/*
** Dinkum C library effected definitions
*/
# ifdef _USING_DINKUM_C_LIBRARY
#  define _GLOBAL_LOCALE       /* undefined for per-thread locales, */
                               /* defined for shared locale         */
# endif

/*
** Namespace support
*/
/* # define _HAS_NAMESPACE                        */
# define _STD_BEGIN
# define _STD_END
# define _C_STD_BEGIN
# define _C_STD_END
# ifdef __cplusplus
#  define _STD                              ::
#  define _CSTD                             ::
# else /* __cplusplus */
#  define _STD
#  define _CSTD
# endif /* __cplusplus */

/*
** Naming properties 
*/
# if defined(__cplusplus)
#  define _C_LIB_DECL extern "C" {
#  define _END_C_LIB_DECL }
#  define _EXTERN_C extern "C" {
#  define _END_EXTERN_C }
# else
#  define _C_LIB_DECL
#  define _END_C_LIB_DECL
#  define _EXTERN_C extern "C" {
#  define _END_EXTERN_C }
# endif /* __cplusplus */

/*
** errno values 
*/
# define _EDOM     33
# define _ERANGE   34
# define _EFPOS    35
# define _EILSEQ   36
# define _ERRMAX   37

/* 
** float properties 
*/
# define _D0     _ADI_FLOAT_ENDIAN
# define _FBIAS  0x7e
# define _FOFF   7
# define _FRND   1
# if defined(__DOUBLES_ARE_FLOATS__)
#  define _DBIAS _FBIAS
#  define _DOFF  _FOFF
# else
#  define _DBIAS 0x3fe   /* IEEE format double and float */
#  if defined(__ADSP21000__) || defined(__ADSPTS__)
#   define _DOFF  20
#  else
#   define _DOFF  4
#  endif
# endif
# if defined(_ADI_SUPPORT_LONG_DOUBLE)
#  define _DLONG  1       /* 1 if 80-bit long double */
#  define _LBIAS  0x3fe   /* 0x3ffe if 80-bit long double */
#  if defined(__ADSP21000__) || defined(__ADSPTS__)
#   define _LOFF  20
#  else
#   define _LOFF  4       /* 15 if 80-bit long double */
#  endif
# else
#  define _DLONG  0       /* 1 if 80-bit long double */
#  define _LBIAS  _FBIAS
#  define _LOFF   _FOFF
#endif

#define _MAX_EXP_DIG   8   /* for parsing numerics */
#define _MAX_INT_DIG   32
#define _MAX_SIG_DIG   36

/* 
** integer properties 
*/
# define _BITS_BYTE  _ADI_BYTE_BITS
# define _C2         1   /* Value 0 if not 2's complement */
# define _CSIGN          /* defined if char is signed */
# define _MBMAX      _ADI_TARG_MBMAX    /* MB_LEN_MAX */

#if !_ADI_TARG_INT16
# define _ILONG          /* defined if 16-bit int */
#endif

/* 
** wchar properties 
*/
# if defined(_ADI_WCHART_UNSIGNED)
  typedef unsigned int _Wintt;
  typedef unsigned int _Wchart;
#  define _WCMIN     0
#  if _ADI_TARG_INT16
#   define _WCMAX    0xffff
#  else
#   define _WCMAX    0xffffffff
#  endif
# else
  typedef int _Wintt;
  typedef int _Wchart;
#  if _ADI_TARG_INT16
#   define _WCMAX    0x7fff
#  else
#   define _WCMAX    0x7fffffff
#  endif
#  define _WCMIN     (-_WCMAX - _C2)
#endif

/*
** signal properties 
*/
# define _SIGABRT    _ADI_ABRTNUM
# define _SIGMAX     _ADI_SIGMAX

      /* stdarg properties */
# ifndef _VA_LIST_DEFINED
  typedef char *  va_list;
#  define _VA_LIST_DEFINED
# endif
typedef va_list _Va_list;
# ifdef _HAS_C9X
#  undef va_copy
   _EXTERN_C
   void _Vacopy(va_list *, va_list);
   _END_EXTERN_C
#  define va_copy(apd, aps)   _Vacopy(&(apd), aps)
# endif /* _HAS_C9X */

/*
** long long support
*/
#if !defined(_NO_LONGLONG)
# define _LONGLONG    long long
# define _ULONGLONG   unsigned long long
# define _LLONG_MAX   0x7fffffffffffffffLL
# define _ULLONG_MAX  0xffffffffffffffffULL
  typedef _LONGLONG   _Longlong;
  typedef _ULONGLONG  _ULonglong;
#else
# define _LLONG_MAX   0x7fffffffL
# define _ULLONG_MAX  0xffffffffUL
  typedef long           _Longlong;
  typedef unsigned long  _ULonglong;
#endif

      /* stdlib properties */
#define _EXFAIL   1   /* Value set to 1 if EXIT_FAILURE */

_EXTERN_C
void _Atexit(void (*)(void));
_END_EXTERN_C

typedef struct _Mbstatet {
   _Wchart _Wchar;
   char _State;
   } _Mbstatet;

/* 
** stdio properties 
*/
#define _Filet   FILE
#define _FNAMAX   64
#define _FOPMAX   16
#define _TNAMAX   16
typedef struct _Fpost {
   long _Off;   /* can be system dependent */
   _Mbstatet _Wstate;
   } _Fpost;
#ifndef _FPOSOFF
 #define _FPOSOFF(fp)   ((fp)._Off)
#endif
#define _FD_VALID(fd)   (0 <= (fd))   /* fd is signed integer */
#define _FD_INVALID   (-1)
#define _FD_TYPE      signed char 

/* 
** storage alignment properties 
*/
# define _AUPBND   _ADI_ALIGNA
# define _ADNBND   _ADI_ALIGNA
# define _MEMBND   _ADI_ALIGNA

/* time properties */
#define _CPS   1
#define _TBIAS   ((70 * 365LU + 17) * 86400)

/*
** bool type
*/
# ifdef _HAS_BOOL_TYPE
#  if defined(__cplusplus)
    typedef bool _Bool;
#  endif
# else
#  error ADI compiler define bool, set _HAS_BOOL_TYPE
# endif 

      /* MISCELLANEOUS MACROS */
# define _ATEXIT_T   void
# define _L(c)   L##c
# define _Mbstinit(x)   mbstate_t x = {0}
# define _MAX   max
# define _MIN   min
# define _TEMPLATE_STAT
# define _NSETJMP 41
# define _NULL       0   /* 0L if pointer same as long */
# define _CRTIMP
# define _CDECL

#endif /* _YVALS */

/*
 * Copyright (c) 1996-1999 by P.J. Plauger.  ALL RIGHTS RESERVED. 
 * Consult your license regarding permissions and restrictions.
 * V3.0:1134 
 */
