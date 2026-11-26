/************************************************************************
 *
 * btc_struct.h
 *
 * (c) Copyright 2003 Analog Devices, Inc.  All rights reserved.
 *
 *
 *  This header file contains Background Telemetry Channel (BTC)
 *  structure definitions.
 ************************************************************************/

#define NAME_LEN  32

typedef struct
{
	char name[NAME_LEN];
	long address;
	long length;
} _BTC_MAP_DATA;

