// --------------------------------------------------------------
// Timer Interrupt and Support Routines.
// --------------------------------------------------------------

#include    "timer.h"
#include    <signal.h>
#include    <21262.h>

ulong   timers[NUM_TIMERS];

// -------------------------
// Local Functions
// -------------------------
static void TimerIRQ(int sig);

// --------------------------------------------------------------
// This should be called once after power up to initialize the
// timer.
// --------------------------------------------------------------
void TimerInit()
{
    interrupt(SIG_TMZ,TimerIRQ);
    timer_set(TIMER_RATE,TIMER_RATE);
    timer_on();

}

static void TimerIRQ(int sig)
{
    int k;

    // -----------------------------------
    // Decrement timers.
    // -----------------------------------
    for(k=0;k < NUM_TIMERS;k++)
        if(timers[k])
            --timers[k];

}

