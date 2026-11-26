/************************************************************************
 *
 * mutex.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* mutex.h */
#endif

#ifndef __MUTEX_H
#define __MUTEX_H

#include <stdlib.h>
#include <stdio.h>

#if defined(__cplusplus) && defined(_ADI_THREADS)
extern "C" void *_Sbrk(size_t);
#endif

/* Defines From Dinkumware Section */

#if defined(__cplusplus)
		/* MULTITHREAD PROPERTIES */
#ifdef _ADI_THREADS

_STD_BEGIN


// These are defined in your CRT with a suitable constructor called.
#define _LOCK_LOCALE 0
#define _LOCK_STREAM 1
#define _LOCK_MALLOC 2
extern "C" void _Lockfileatomic(FILE*);
extern "C" void _Unlockfileatomic(FILE*);
extern "C" void _Locksyslock(int);
extern "C" void _Unlocksyslock(int);

    // CLASS _Mutex
class _Mutex
  { // lock under program control
public:
  _Mutex();
  ~_Mutex();
  void _Lock();
  void _Unlock();
private:
  int lock_level;
};

    // CLASS _Lockit
class _Lockit
  { // lock while object in existence -- MUST NEST
public:
  explicit _Lockit();
  explicit _Lockit(int);
  ~_Lockit();
private:
  _Mutex  mutex;
  };


_STD_END

#else /* ! _ADI_THREADS */

 /*required by Dinkumware C sources*/
 #define _Locksyslock(x)	 (void)0
 #define _Unlocksyslock(x)	 (void)0
 #define _Lockfileatomic(str)    (void)0
 #define _Unlockfileatomic(str)  (void)0
 #define _LOCK_LOCALE	0
 #define _LOCK_MALLOC	1
 #define _LOCK_STREAM	2
 #define _MAX_LOCK		3	/* one more than highest lock number */

_STD_BEGIN
		// CLASS _Lockit
class _Lockit
	{	// lock while object in existence -- MUST NEST
public:
   #define _LOCKIT(x)
	explicit _Lockit() 
        {	
          // do nothing
        }

	explicit _Lockit(int) 
        {	 
          // do nothing
        }

	~_Lockit() 
        { 
          // do nothing
        }
	};

class _Mutex
        {
public:
        void _Lock()
        {
          // do nothing
        }
        void _Unlock()
        {
          // do nothing
        }
};

_STD_END
#endif /* _ADI_THREAD */

#else  /* C Only */

#ifdef _USING_DINKUM_C_LIBRARY  /* only relevant for Dinkumware C library */

#ifndef _ADI_THREADS
 #define _Locksyslock(x)	 (void)0
 #define _Unlocksyslock(x)	 (void)0
 #define _Lockfileatomic(str)    (void)0
 #define _Unlockfileatomic(str)  (void)0
 #define _LOCK_LOCALE	0
 #define _LOCK_MALLOC	1
 #define _LOCK_STREAM	2
 #define _MAX_LOCK		3	/* one more than highest lock number */

#else /* _ADI_THREAD */

#define _LOCK_MALLOC 0
#define _LOCK_LOCALE 1
#define _LOCK_STREAM 2
#define _LOCK_FILEIO 3
void _Locksyslock(int);
void _Unlocksyslock(int);
void _Lockfileatomic(FILE*);
void _Unlockfileatomic(FILE*);

#endif /* _ADI_THREADS */

#endif /* _USING_DINKUM_C_LIBRARY */

#endif /* __cplusplus */

#endif /* __MUTEX_DEFINED */

/* end of file */

