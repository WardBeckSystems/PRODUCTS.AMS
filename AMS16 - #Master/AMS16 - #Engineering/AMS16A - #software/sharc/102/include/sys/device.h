/************************************************************************
 *
 * sys/device.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* device.h */
#endif

#ifndef __SYS_DEVICE_DEFINED

#ifndef MAXDEVS
#define MAXDEVS 10
#endif

#define isokaydev(dev) ((dev)>0 && (dev)<MAXDEVS && devtab[dev])
#define isokayfd(fd) ((fd)>0&&(fd)<MAXDEVS)

typedef int dev_t;

typedef struct deventry *deventry_t;

struct deventry {
  short major;
  short devpage;             /* This is where the devices code resides. */
  long  devinfo;
  int (* open)(deventry_t dev, char *ap);
  int (* close)(deventry_t dev);
  int (* read)(deventry_t dev, char *block, int len);
  int (* write)(deventry_t dev, char *block, int len);
  int (* seek)(deventry_t dev, long addr, int whence);
  int (* ctrl)(deventry_t dev, int op, int arg1, int arg2);
  int (* flush)(deventry_t dev);
};

#define DECLARE_DEVICE_ENTRY(name, major)\
   struct deventry __device_ops_##name = { major, 0, 0,\
     name##_open, name##_close, \
     name##_read, name##_write,\
     name##_seek, name##_ctrl, name##_flush };

#if 0
/* This is usualy part of DECLARE_DEVICE_ENTRY but it is not
   because the 21k environment doesn't support this type of 
   thing well. */
asm(".endseg;"\
    ".segment/pm ini; call _" ## #name ## "_init; .endseg;"\
    ".segment/pm seg_pmco;");
#endif

#define INSTALL_DEVICE(name)\
do { \
       extern struct deventry __device_ops_##name;\
       install_device (&__device_ops_##name);\
   } while (0)

extern struct deventry *devtab[MAXDEVS];

#endif
