/************************************************************************
 *
 * stdlib.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.11 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* stdlib.h */
#endif

#ifndef __STDLIB_DEFINED
#define __STDLIB_DEFINED

#ifndef NULL
# if defined(__cplusplus) 
#  define NULL	0
# else
#  define NULL	((void *)0)
# endif
#endif

#define EXIT_FAILURE       1
#define EXIT_SUCCESS       0
#define RAND_MAX       2147483647
#define MB_CUR_MAX         1

#ifndef __SIZE_T_DEFINED
#define __SIZE_T_DEFINED
  typedef long unsigned int size_t;
#endif

#ifndef	__WCHAR_T_DEFINED
#define __WCHAR_T_DEFINED
  typedef int wchar_t;
#endif


typedef struct {int quot; int rem;} div_t;
typedef struct {long int quot; long int rem;} ldiv_t;

#if defined(__cplusplus)
extern "C" {
#endif

  div_t  div(int _numer, int _denom);
  ldiv_t ldiv(long _numer, long _denom);

#if defined(__cplusplus)
}   /* extern "C" */
#endif

#if defined(__cplusplus)
  __inline ldiv_t div(long _numer, long _denom)
  {
     return ldiv(_numer,_denom);
  } 
#endif


/* =============== Character conversion to integral type =============== 
 *
 *             int atoi   (const char *a);
 *            long atol   (const char *a);
 *            long strtol (const char *a, char **b, int _base);
 *   unsigned long strtoul(const char *a, char **b, int _base);
 * =====================================================================
 */
#if defined(__cplusplus) 
extern "C" {
#endif

  int __atoiD(const char __dm *_a);
  int __atoiP(const char __pm *_a);

  long __atolD(const char __dm *_a);
  long __atolP(const char __pm *_a);

  long __strtolDD(const char __dm *_a, char __dm **_b, int _base);
  long __strtolDP(const char __dm *_a, char __pm **_b, int _base);
  long __strtolPD(const char __pm *_a, char __dm **_b, int _base);
  long __strtolPP(const char __pm *_a, char __pm **_b, int _base);

  unsigned long __strtoulDD(const char __dm *a, char __dm **b, int _base);
  unsigned long __strtoulDP(const char __dm *a, char __pm **b, int _base);
  unsigned long __strtoulPD(const char __pm *a, char __dm **b, int _base);
  unsigned long __strtoulPP(const char __pm *a, char __pm **b, int _base);

#if defined(__cplusplus)
}   /* extern "C" */
extern "C++" {

  __inline int atoi(const char __dm *_a)
  {
    return __atoiD(_a);
  }

  __inline int atoi(const char __pm *_a)
  {
    return __atoiP(_a);
  }

  __inline long atol(const char __dm *_a)
  {
    return __atolD(_a);
  }

  __inline long atol(const char __pm *_a)
  {
    return __atolP(_a);
  }

  __inline long strtol(const char __dm *_nptr, 
                             char __dm **_endptr, int _base)
  {
    return __strtolDD(_nptr, _endptr, _base);
  }

  __inline long strtol(const char __dm *_nptr, 
                             char __pm **_endptr, int _base)
  {
    return __strtolDP(_nptr, _endptr, _base);
  }

  __inline long strtol(const char __pm *_nptr, 
                             char __dm **_endptr, int _base)
  {
    return __strtolPD(_nptr, _endptr, _base);
  }

  __inline long strtol(const char __pm *_nptr, 
                             char __pm **_endptr, int _base)
  {
    return __strtolPP(_nptr, _endptr, _base);
  }

  __inline unsigned long strtoul(const char __dm *_nptr,
                                       char __dm **_endptr, int _base)
  {
    return __strtoulDD(_nptr, _endptr, _base);
  }

  __inline unsigned long strtoul(const char __dm *_nptr, 
                                       char __pm **_endptr, int _base)
  {
    return __strtoulDP(_nptr, _endptr, _base);
  }

  __inline unsigned long strtoul(const char __pm *_nptr,
                                       char __dm **_endptr, int _base)
  {
    return __strtoulPD(_nptr, _endptr, _base);
  }

  __inline unsigned long strtoul(const char __pm *_nptr, 
                                       char __pm **_endptr, int _base)
  {
    return __strtoulPP(_nptr, _endptr, _base);
  }

}      /* extern "C++" */

#else  /* __cplusplus  */

  int atoi(const char *a);
#define atoi(a)  __adi_generic("__atoi", a)(a)

  long atol(const char *a);
#define atol(a)  __adi_generic("__atol", a)(a)

  long strtol(const char *a, char **b, int _base);
#define strtol(a, b, c)  __adi_generic("__strtol", a, b)(a, b, c)

  unsigned long strtoul(const char *a, char **b, int _base);
#define strtoul(a, b, c)  __adi_generic("__strtoul", a, b)(a, b, c)

#endif /* __cplusplus  */



/* ============ Character conversion to floating point type ============ 
 *
 *          double atof(const char *_bptr);
 *     long double atold(const char *_bptr);
 *
 *          double strtod(const char *_nptr, char **_endptr);
 *     long double strtold(const char *_nptr, char **_endptr);
 * ===================================================================== 
 */
#if defined(__cplusplus)
extern "C" {
#endif

  float __atoffD(const char __dm *_bptr);
  float __atoffP(const char __pm *_bptr);

  long double __atofD(const char __dm *_bptr);
  long double __atofP(const char __pm *_bptr);

            _Pragma("linkage_name ___atofD")
  long double atold(const char *_bptr);

  float __strtodfDD(const char __dm *_nptr, char __dm **_endptr);
  float __strtodfDP(const char __dm *_nptr, char __pm **_endptr);
  float __strtodfPD(const char __pm *_nptr, char __dm **_endptr);
  float __strtodfPP(const char __pm *_nptr, char __pm **_endptr);

  long double __strtodDD(const char __dm *_nptr, char __dm **_endptr);
  long double __strtodDP(const char __dm *_nptr, char __pm **_endptr);
  long double __strtodPD(const char __pm *_nptr, char __dm **_endptr);
  long double __strtodPP(const char __pm *_nptr, char __pm **_endptr);

            _Pragma("linkage_name ___strtodDD")
  long double strtold(const char *_nptr, char **_endptr);


#if defined(__cplusplus)
}   /* extern "C" */
extern "C++" {

#ifdef __DOUBLES_ARE_FLOATS__

  __inline double atof(const char __dm *_bptr)
  {
    return __atoffD(_bptr);
  }

  __inline double atof(const char __pm *_bptr)
  {
    return __atoffP(_bptr);
  }

  __inline double strtod(const char __dm *_nptr, char __dm **_endptr)
  {
    return __strtodfDD(_nptr, _endptr);
  }

  __inline double strtod(const char __dm *_nptr, char __pm **_endptr)
  {
    return __strtodfDP(_nptr, _endptr);
  }

  __inline double strtod(const char __pm *_nptr, char __dm **_endptr)
  {
    return __strtodfPD(_nptr, _endptr);
  }

  __inline double strtod(const char __pm *_nptr, char __pm **_endptr)
  {
    return __strtodfPP(_nptr, _endptr);
  }

#else  /* __DOUBLES_ARE_FLOATS__ */

  __inline double atof(const char __dm *_bptr)
  {
    return __atofD(_bptr);
  } 

  __inline double atof(const char __pm *_bptr)
  {
    return __atofP(_bptr);
  }

  __inline double strtod(const char __dm *_nptr, char __dm **_endptr)
  {
    return __strtodDD(_nptr, _endptr);
  }

  __inline double strtod(const char __dm *_nptr, char __pm **_endptr)
  {
    return __strtodDP(_nptr, _endptr);
  }
 
  __inline double strtod(const char __pm *_nptr, char __dm **_endptr)
  {
    return __strtodPD(_nptr, _endptr);
  }

  __inline double strtod(const char __pm *_nptr, char __pm **_endptr)
  {
    return __strtodPP(_nptr, _endptr);
  }

#endif /* __DOUBLES_ARE_FLOATS__ */

}      /* extern "C++" */
#else  /* __cplusplus  */


  double atof(const char *_bptr);

  double strtod(const char *_nptr, char **_endptr);

#ifdef __DOUBLES_ARE_FLOATS__

#define atof(a)  __adi_generic("__atoff", a)(a)

#define strtod(a, b)  __adi_generic("__strtodf", a, b)(a, b)

#else  

#define atof(a)  __adi_generic("__atof", a)(a)

#define strtod(a, b)  __adi_generic("__strtod", a, b)(a, b)

#endif /* __DOUBLES_ARE_FLOATS__ */

#endif /* __cplusplus  */


/* =============== Hardware Supported Integer Operators ================ 
 *
 * ===================================================================== 
 */
#if defined(__cplusplus)
extern "C" {
#endif

  int  abs(int _j);
  int  avg(int _a, int _b);
  int  max(int _a, int _b);
  int  min(int _a, int _b);
  int  clip(int _a, int _b);

  long labs(long _j);
  long lavg(long _a, long _b);
  long lmax(long _a, long _b);
  long lmin(long _a, long _b);
  long lclip(long _a, long _b);

#if !defined(__NO_BUILTIN)
#define abs     __builtin_abs
#define avg     __builtin_avg
#define clip    __builtin_clip
#define labs    __builtin_labs
#define lavg    __builtin_lavg
#define lclip   __builtin_lclip
#define lmax    __builtin_lmax
#define lmin    __builtin_lmin

#if defined(__cplusplus)
  __inline int  max(int _a, int _b)
  {
    return ( _a > _b ? _a : _b );
  }

  __inline int  min(int _a, int _b)
  {
    return ( _a < _b ? _a : _b );
  }
#else
#define max     __builtin_max
#define min     __builtin_min
#endif /* __cplusplus  */

#else  /* __NO_BUILTIN */

  __inline int  abs(int _a)
  {
    return  ( _a < 0 ? -_a : _a );
  }

  __inline int  avg(int _a, int _b)
  {
    return ((_a + _b) >> 1);
  }

  __inline int  max(int _a, int _b)
  {
    return ( _a > _b ? _a : _b );
  }

  __inline int  min(int _a, int _b)
  {
    return ( _a < _b ? _a : _b );
  }

  __inline long labs(long _a)
  {
    return ( _a < 0 ? -_a : _a );
  }

  __inline long lavg(long _a, long _b)
  {
    return ((_a + _b) >> 1);
  }

  __inline long lmax(long _a, long _b)
  {
    return ( _a > _b ? _a : _b );
  }

  __inline long lmin(long _a, long _b)
  {
    return ( _a < _b ? _a : _b );
  }

#endif /* __NO_BUILTIN */

#if defined(__cplusplus)
}   /* extern "C" */
#endif


/* =====================================================================
 * =====================================================================
 */
#if defined(__cplusplus) 
extern "C" {
#endif

  int    rand(void);
  void   srand(unsigned int _seed);

  void  *calloc(size_t _nmemb, size_t _size);
  void  *malloc(size_t _size);
  void  *realloc(void *_prt, size_t _size);
  void   free(void *_ptr);

  void   abort(void);
  void   exit(int _status);

  char  *getenv(const char *_name);
  int    system(const char *_string);


  typedef void _t_atexit_fp(void);
  typedef int _t_compare_fp(const void *, const void *);

  int   atexit(_t_atexit_fp);

  void *bsearch(const void*, const void*, size_t, size_t, _t_compare_fp);
  void  qsort(void*, size_t, size_t, _t_compare_fp);

#if defined(__cplusplus)
} /* extern "C" */

  /* C++ linkage */
  typedef int _t_cpp_compare_fp(const void *, const void *);

  __inline int atexit(void (*_func)(void))
  {
    return atexit( (_t_atexit_fp *) _func);
  }

  __inline void *bsearch(const void* _key, const void* _base,
                         size_t _nelem, size_t _size, 
                         _t_cpp_compare_fp _func)
  {
    return bsearch(_key, _base, _nelem, _size, (_t_compare_fp *) _func);
  }

  __inline void qsort(void* _base, size_t _nelem,
                      size_t _size, _t_cpp_compare_fp _func)
  {
    return qsort(_base, _nelem, _size, (_t_compare_fp *) _func);
  }

#endif  /* __cplusplus */


/* ========================= Alternate Heaps =========================== 
 *
 *    Analog extensions for heap management
 *
 * ===================================================================== 
 */
#if defined(__cplusplus)
extern "C" {
#endif

  int    _heap_lookup_name(char * _heap_name);
  void  *_heap_calloc(int _heap_index, size_t _nmemb, size_t _size);
  void   _heap_free(int _heap_index, void *_ptr);
  void  *_heap_malloc(int _heap_index, size_t _size);
  void  *_heap_realloc(int _heap_index, void *_prt, size_t _size);

#ifndef _ADI_THREADS
  int    _heap_switch(int _heap_index);
  int    set_alloc_type(char * _heap_name);
#endif

#if defined(__cplusplus) 
}
#endif

#define  heap_lookup_name  _heap_lookup_name
#define  heap_calloc       _heap_calloc
#define  heap_free         _heap_free
#define  heap_malloc       _heap_malloc
#define  heap_realloc      _heap_realloc

#ifndef _ADI_THREADS
#define  heap_switch       _heap_switch
#endif


/* ======================== Analog Extensions ==========================
 *
 *                        int count_ones(int x);
 *                        int lcount_ones(long x);
 * =====================================================================
 */
#if defined(__cplusplus)
extern "C" {
#endif

  int count_ones(int x);
  
                   _Pragma("linkage_name _count_ones")
  int lcount_ones(long x);

#if defined(__cplusplus)
}
#endif


#endif  /* __STDLIB_DEFINED */

