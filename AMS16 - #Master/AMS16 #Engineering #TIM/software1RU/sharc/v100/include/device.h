/************************************************************************
 *
 * device.h 
 *
 * (c) Copyright 2000-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.9 $
 ************************************************************************/

#ifndef _DEVICE_H
#define _DEVICE_H

#ifndef MAXDEV
# define MAXDEV 10
#endif

#ifndef MAXFD
# define MAXFD  25
#endif

#if defined(__ADSPBLACKFIN__)
#define FILEIO 0
#define PRIMIO 1
#define PCI_IO 2
#define CSIMIO 3  
#else
#define PRIMIO 0
#define FILEIO 1
#define PCI_IO 2
#define CSIMIO 3  
#endif

/* Device Entry Structure. Each device will have one assoc.'d with it */
struct DevEntry{
  int   DeviceID;
  void  *data;

  int   (*init)(struct DevEntry *dev);
  int   (*open)(const char *name, int mode);
  int   (*close)(int fd);
  int   (*write)(int fd, unsigned char *buf, int size);
  int   (*read)(int fd, unsigned char *buf, int size);
  long   (*seek)(int fd, long offset, int whence);
};


typedef struct DevEntry DevEntry;
typedef struct DevEntry *DevEntry_t;

/* structure containing a pointer to a Device Entry Struct and a file des. */
typedef struct sDevTab{
  int           DevFileDes;
  int           DeviceID;
} sDevTab;

/* addition of customised device drivers */
int add_devtab_entry(DevEntry_t);

#endif /* _DEVICE_H */
