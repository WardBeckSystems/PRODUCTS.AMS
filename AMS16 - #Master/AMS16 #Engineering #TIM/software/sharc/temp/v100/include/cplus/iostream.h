/************************************************************************
 *
 * iostream.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * (c) Copyright 1992-2001 by P.J. Plauger.  ALL RIGHTS RESERVED.
 * $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* iostream.h */
#endif

#ifndef _IOSTREAM_H_
#define _IOSTREAM_H_
#include <istream>

_STD_BEGIN

// OBJECTS
static ios_base::Init _Ios_init0;
extern istream cin;
extern ostream cout;
_STD_END

#ifdef _HAS_NAMESPACE
  using namespace std;
#else
#endif /* _HAS_NAMESPACE */
#endif /* _IOSTREAM_H_ */

/*
 * Copyright (c) 1992-2001 by P.J. Plauger.  ALL RIGHTS RESERVED.
 * Consult your license regarding permissions and restrictions.
 * V3.10:1134 
 */
