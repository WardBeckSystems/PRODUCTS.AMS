/************************************************************************
 *
 * sys/major.h 
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $ 
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* major.h */
#endif

#define MAXDEVS  6
#define MAXFILES 20

#define DEV_TTY     1
#define DEV_MEM     2
#define DEV_SER     3
#define DEV_CONSOLE 4
#define DEV_AD1847  5
