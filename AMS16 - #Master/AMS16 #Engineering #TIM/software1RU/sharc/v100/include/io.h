/************************************************************************
 *
 * io.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

/* Low-level I/O functions */

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* io.h */
#endif

#ifndef _IO_H
#define _IO_H

#include <sys/major.h>

#define TTY_INIT tty_init

#if defined(__cplusplus) 
extern "C" {
#endif

extern int open  (int _dev, ...);
extern int close (int _fd);
extern int read  (int _fd, char *_block, int _len);
extern int write (int _fd, char *_block, int _len);
extern int seek  (int _fd, long _addr, int _whence);
extern int ctrl  (int _fd, int _op, int _arg1, int _arg2);
extern int flush (int _fd);

#if defined(__cplusplus) 
}
#endif

#endif

