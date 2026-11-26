/************************************************************************
 *
 * 21262.h
 *
 * (c) Copyright 2003-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.9 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* 21262.h */
#endif

#if !defined(__21262_DEFINED)
#define __21262_DEFINED

#ifndef __H_INLINE
#define __H_INLINE __inline
#endif

#ifndef __SIZE_T_DEFINED
#define __SIZE_T_DEFINED
typedef unsigned long int size_t;
#endif

#if defined(__cplusplus)
extern "C" {
#endif
void			idle(void);

__H_INLINE int		timer_set(unsigned int _tperiod, unsigned int _tcount);
__H_INLINE unsigned int	timer_on(void);
__H_INLINE unsigned int	timer_off(void);

int			poll_flag_in(int _flag, int _mode);
int			set_flag(int _flag, int _mode);

#define READ_FLAG0 0
#define READ_FLAG1 1
#define READ_FLAG2 2
#define READ_FLAG3 3
#define READ_FLAG4 4
#define READ_FLAG5 5
#define READ_FLAG6 6
#define READ_FLAG7 7
#define READ_FLAG8 8
#define READ_FLAG9 9
#define READ_FLAG10 10
#define READ_FLAG11 11
#define READ_FLAG12 12
#define READ_FLAG13 13
#define READ_FLAG14 14
#define READ_FLAG15 15

#define SET_FLAG0 0
#define SET_FLAG1 1
#define SET_FLAG2 2
#define SET_FLAG3 3
#define SET_FLAG4 4
#define SET_FLAG5 5
#define SET_FLAG6 6
#define SET_FLAG7 7
#define SET_FLAG8 8
#define SET_FLAG9 9
#define SET_FLAG10 10
#define SET_FLAG11 11
#define SET_FLAG12 12
#define SET_FLAG13 13
#define SET_FLAG14 14
#define SET_FLAG15 15

#define SET_FLAG 0
#define CLR_FLAG 1
#define TGL_FLAG 2
#define TST_FLAG 3

#define FLAG_IN_LO_TO_HI 0
#define FLAG_IN_HI_TO_LO 1
#define FLAG_IN_HI 2
#define FLAG_IN_LO 3
#define FLAG_IN_TRANSITION 4
#define RETURN_FLAG_STATE 5

#define CYCLE_COUNT_START(cntr) asm("r0 = emuclk; %0 = r0;": "=k" (cntr):"d" (cntr): "r0")
#define CYCLE_COUNT_STOP(cntr)  asm("r0 = emuclk; r1 = %1; r2 = 4; r0 = r0 - r2; r0 = r0 - r1; %0 = r0;":"=k" (cntr):"d" (cntr):"r0", "r1", "r2")

__H_INLINE unsigned int
timer_on(void)
{
  int _tcount;

  __asm volatile ("\n\tBIT SET MODE2 32;\n"
		"\t%0=TCOUNT;" : "=d" (_tcount));
  return _tcount;
}

__H_INLINE unsigned int
timer_off(void)
{
  int _tcount;

  __asm volatile ("\n\tBIT CLR MODE2 32;\n"
		"\t%0=TCOUNT;" : "=d" (_tcount));
  return _tcount;
}

__H_INLINE int
timer_set(unsigned int _period, unsigned int _count)
{
  int _success;

  __asm volatile ("\n\tTPERIOD=%1;\n"
		"\tTCOUNT=%2;\n"
		"\t%0=MODE2;\n"
		"\t%0=FEXT %0 by 5:1;": "=&d" (_success)
		: "d" (_period), "d" (_count) :
  		);
  return _success;
}



int test_and_set_semaphore(void *_semaphore, int _test_value, int _set_value,
			   int _timeout);
int set_semaphore(void *_semaphore, int _set_value, int _timeout);

__H_INLINE int fpack(float);
__H_INLINE float funpack(int);

/* Returns an integer representing the floating point value X
   in 16-bit floating point format. */
__H_INLINE int
fpack(float _x)
{
    int _packed;
    __asm volatile ("%0=fpack %1;": "=d" (_packed) : "F" (_x));
    return _packed;
}

/* Returns the float value corresponding to the 16-bit floating
   point value represented in X. */
__H_INLINE float
funpack(int _x)
{
    float _unpacked;
    __asm volatile ("%0=funpack %1;": "=F" (_unpacked) : "d" (_x));
    return _unpacked;
}

#if defined(__cplusplus) 
}
#endif

/* Circular buffer support for the circular buffer operations:
 *
 * ptrdiff_t circindex(ptrdiff_t index, ptrdiff_t incr, size_t num_items);
 * void * circptr(void * ptr, ptrdiff_t incr, void * base, size_t buflen);
 */

#define circindex __builtin_circindex
#define circptr __builtin_circptr

#endif /* __21262_DEFINED */



