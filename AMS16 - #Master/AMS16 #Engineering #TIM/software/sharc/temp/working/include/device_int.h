/************************************************************************
 *
 * device_int.h 
 *
 * (c) Copyright 2000-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.11 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* device_int.h */
#endif

#ifndef _DEVICE_INT_H
#define _DEVICE_INT_H

#ifdef __cplusplus
extern "C" {
#endif

int
_dev_open(int dev, char *buf, int mode);

int
_dev_close(int fd);

int
_dev_write(int fd, void *buf, int size);

int
_dev_read(int fd, char *buf, int size);

long
_dev_seek(int fd, long offset, int whence);

int
_dev_dup(int fd);

extern int __default_io_device;
int get_default_io_device(void);
void set_default_io_device(int);

#ifdef __cplusplus
  } // extern "C"
#endif

#endif /* _DEVICE_INT_H */
