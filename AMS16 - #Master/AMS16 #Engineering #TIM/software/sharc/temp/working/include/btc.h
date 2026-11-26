/************************************************************************
 *
 * btc.h
 *
 * (c) Copyright 2003 Analog Devices, Inc.  All rights reserved.
 *
 *
 *  This header file contains Background Telemetry Channel (BTC)
 *  function definitions.
 ************************************************************************/

#ifndef _BTC_H_
#define _BTC_H_

	///////////////////////
	// BTC Command Values
	///////////////////////
	#define BTC_CMD_QUERY		1
	#define BTC_CMD_RD			2
	#define BTC_CMD_WR			4

	/////////////////////
	// BTC State Values
	/////////////////////
	#define BTC_STATE_WAITING_CMD	0x01		// BTC is idle awaiting a new command
	#define BTC_STATE_WAITING_ADDR	0x02		// BTC has received a command and is awaiting a starting addrress
	#define BTC_STATE_WAITING_LEN	0x04		// BTC has received a command and starting address and is now waiting for a length
	#define BTC_STATE_QUERY			0x08		// BTC Query (stage1) command is in progress
	#define BTC_STATE_QUERY_INFO    0x10		// BTC Query (stage2) command is in progress
	#define BTC_STATE_RD			0x20		// BTC Read command is in progress
	#define BTC_STATE_WR			0x40		// BTC Write command is in progress


	#ifdef __ECC__		// C or C++

		#include "btc_struct.h"

		#define BTC_MAP_BEGIN			_BTC_MAP_DATA  _btc_map[] = {
		#define BTC_MAP_ENTRY(N,A,L)	{ N, A, L },
		#define BTC_MAP_END				}; \
										int _btc_nNumBtcMapEntries = sizeof(_btc_map)/sizeof(_BTC_MAP_DATA);

		#define BTC_CHANNEL_ADDR(I)		_btc_map[I].address
		#define BTC_CHANNEL_LEN(I)		_btc_map[I].length


		extern "C" void btc_init(void);
		extern "C" void btc_isr(int);
		extern "C" int btc_plot_array(long chan, long arrayAddress, long length);
		extern "C" int btc_plot_value(long chan, long valueAddress);

	#else				// assembly

		.import "btc_struct.h";

		#define BTC_MAP_BEGIN			.align 4; .struct _BTC_MAP_DATA __btc_map[] = {
		#define BTC_MAP_ENTRY(N,A,L)    { N, A, L },
		#define BTC_MAP_END				}; \
										.var __btc_nNumBtcMapEntries = sizeof(__btc_map)/sizeof(_BTC_MAP_DATA);
		// dst MUST be either a P register or a DAG I register
		#define BTC_CHANNEL_ADDR(index, dst)	\
				i0 = __btc_map + (index*sizeof(_BTC_MAP_DATA)) + offsetof(_BTC_MAP_DATA, address);	\
				dst = dm(i0, 0);			\
				nop

		// dst CANNOT be R0 or P0
		#define BTC_CHANNEL_LEN(index, dst)	\
		 		i0 = __btc_map + (index*sizeof(_BTC_MAP_DATA)) + offsetof(_BTC_MAP_DATA, length);	\
		 		dst = dm(i0, 0);			\
		 		nop

		#define BTC_MAP_LEN		length(__btc_map)


		// global functions
		.extern _btc_init;
		.extern _btc_isr;
		.extern	_btc_plot_array;
		.extern _btc_plot_value;
		//.extern _BTC_CHANNEL_ADDR;
		//.extern _BTC_CHANNEL_LEN;

		// global variables
		.extern	__btc_nNumBtcMapEntries;
		.extern __btc_map;

	#endif	// end #ifdef __ECC__
#endif  	// end #ifndef _BTC_H_


