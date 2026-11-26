/************************************************************************
 *
 * processor_include.h
 *
 * (c) Copyright 2003-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.9 $
 ************************************************************************/

#if defined(__ADSP21020__)
# include <21020.h>
#elif defined(__ADSP21060__) || defined(__ADSP21061__) || defined(__ADSP21062__)
# include <21060.h>
#elif defined(__ADSP21065L__)
# include <21065l.h>
#elif defined(__ADSP21160__) || defined(__ADSP21161__)
# include <21160.h>
#elif defined(__ADSP21261__) || defined(__ADSP21262__) || defined(__ADSP21262__) || defined(__ADSP21266__) || defined(__ADSP21267__)
# include <21262.h>
#elif defined(__ADSP21363__) 
# include <21363.h>
#elif defined(__ADSP21364__)
# include <21364.h>
#elif defined(__ADSP21365__)
# include <21365.h>
#endif
