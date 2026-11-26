/************************************************************************
 *
 * comm.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.10 $
 ************************************************************************/
#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* comm.h */
#endif

#ifndef __COMM_DEFINED
#define __COMM_DEFINED

#if defined(__cplusplus)
extern "C" {
#endif

#if defined(__2116x__) && defined(__2116x_REL6_0__)
#include <filter.h>
#else

         /* A-Law companding */
          int a_compress(int _input);
          int a_expand(int _input);

         /* Mu-Law companding */
          int mu_expand(int _input);
          int mu_compress(int _input);

#endif

#if defined(__cplusplus)
}
#endif

#endif    /* __COMM_DEFINED */
