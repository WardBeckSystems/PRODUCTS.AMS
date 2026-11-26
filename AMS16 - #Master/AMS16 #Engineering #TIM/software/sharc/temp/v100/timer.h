#ifndef TIMER_H
#define TIMER_H

#include    "stddef.h"

#define TIMER_RATE      100000          // 1 msec rate based on 100MHZ system freq

// -------------------------------------------------------
// These are the software timers. The application can 
// add and remove timers here by simply adding to the
// enum list. Make sure that NUM_TIMERS is last in the 
// list.
//
// -------------------------------------------------------
enum    {GP_TIMER0,GP_TIMER1,NUM_TIMERS};

extern ulong timers[];

#define SetTimer(a,b)   timers[a]=(b)       // in msec
#define TimerExpired(a) (!timers[a])                

// ---------------------------------
// Misc Functions
// ---------------------------------
void TimerInit();

#endif


