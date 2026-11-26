/************************************************************************
 *
 * signal.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.18 $
 ************************************************************************/

#ifndef __SIGNAL_DEFINED
#define __SIGNAL_DEFINED

#if defined(__ADSP21020__)

# define SIG_SOVF       3
# define SIG_TMZ0       4
# define SIG_IRQ3       5
# define SIG_IRQ2       6
# define SIG_IRQ1       7
# define SIG_IRQ0       8
# define SIG_CB7        11
# define SIG_CB15       12
# define SIG_TMZ        14
# define SIG_FIX        15
# define SIG_FLTO       16
# define SIG_FLTU       17
# define SIG_FLTI       18
# define SIG_USR0       24
# define SIG_USR1       25
# define SIG_USR2       26
# define SIG_USR3       27
# define SIG_USR4       28
# define SIG_USR5       29
# define SIG_USR6       30
# define SIG_USR7       31

# define ___SIG_FIRST_INTERRUPT SIG_SOVF
# define ___SIG_LAST_HARDWARE_INT SIG_USR7

#endif /* __ADSP21020__ */

/*****************************************************************************/

#if defined(__2106x__)

# define SIG_SOVF       3
# define SIG_TMZ0       4
# define SIG_VIRPTI     5
# define SIG_IRQ2       6
# define SIG_IRQ1       7
# define SIG_IRQ0       8
# define SIG_SPR0I      10
# define SIG_SPR1I      11
# define SIG_SPT0I      12
# define SIG_SPT1I      13

# if !defined(__ADSP21061__) && !defined(__ADSP21065L__)
#  define SIG_LP2I      14
#  define SIG_LP3I      15
# endif

# define SIG_EP0I       16
# define SIG_EP1I       17

# if !defined(__ADSP21061__) && !defined(__ADSP21065L__)
#  define SIG_EP2I      18
#  define SIG_EP3I      19
#  define SIG_LSRQ      20
# endif

# define SIG_CB7        21
# define SIG_CB15       22
# define SIG_TMZ        23
# define SIG_FIX        24
# define SIG_FLTO       25
# define SIG_FLTU       26
# define SIG_FLTI       27
# define SIG_USR0       28
# define SIG_USR1       29
# define SIG_USR2       30
# define SIG_USR3       31

# define ___SIG_FIRST_INTERRUPT SIG_SOVF
# define ___SIG_LAST_HARDWARE_INT SIG_USR3

#endif /* __2106x__ */

/*****************************************************************************/
 
#if defined(__2116x__)

# define SIG_IICDI      2
# define SIG_SOVF       3
# define SIG_TMZ0       4
# define SIG_VIRPTI     5
# define SIG_IRQ2       6
# define SIG_IRQ1       7
# define SIG_IRQ0       8

# if defined(__ADSP21160__)
#  define SIG_SPR0I     10
#  define SIG_SPR1I     11
#  define SIG_SPT0I     12
#  define SIG_SPT1I     13
# else
#  define SIG_SP0I      10
#  define SIG_SP1I      11
#  define SIG_SP2I      12
#  define SIG_SP3I      13
# endif

# define SIG_LP0I       14
# define SIG_LP1I       15

# if defined(__ADSP21160__)
#  define SIG_LP2I      16
#  define SIG_LP3I      17
#  define SIG_LP4I      18
#  define SIG_LP5I      19
#  define SIG_EP0I      20
#  define SIG_EP1I      21
#  define SIG_EP2I      22
#  define SIG_EP3I      23
#  define SIG_LSRQ      24
#  define SIG_CB7       25
#  define SIG_CB15      26
#  define SIG_TMZ       27
#  define SIG_FIX       28
#  define SIG_FLTO      29
#  define SIG_FLTU      30
#  define SIG_FLTI      31
#  define SIG_USR0      32
#  define SIG_USR1      33
#  define SIG_USR2      34
#  define SIG_USR3      35
# else
#  define SIG_SPIRI     16
#  define SIG_SPITI     17
#  define SIG_EP0I      18
#  define SIG_EP1I      19
#  define SIG_EP2I      20
#  define SIG_EP3I      21
#  define SIG_LSRQ      22
#  define SIG_CB7       23
#  define SIG_CB15      24
#  define SIG_TMZ       25
#  define SIG_FIX       26
#  define SIG_FLTO      27
#  define SIG_FLTU      28
#  define SIG_FLTI      29
#  define SIG_USR0      30
#  define SIG_USR1      31
#  define SIG_USR2      32
#  define SIG_USR3      33
# endif /* !__ADSP21161__ */

# define ___SIG_FIRST_INTERRUPT SIG_IICDI
# define ___SIG_LAST_HARDWARE_INT SIG_USR3

# endif /* __2116x__ */

/*****************************************************************************/

#if defined(__2126x__)
# define SIG_IICDI      2
# define SIG_SOVF       3
# define SIG_TMZ0       4

# define SIG_BKP        6

# define SIG_IRQ2       8
# define SIG_IRQ1       9
# define SIG_IRQ0       10
# define SIG_DAIH       11
# define SIG_SPIH       12
# define SIG_GPTMR0     13
# define SIG_SP1        14
# define SIG_SP3        15
#if defined(__ADSP21262__) || defined(__ADSP21266__)
# define SIG_SP5        16
#endif
# define SIG_SP0        17
# define SIG_SP2        18
#if defined(__ADSP21262__) || defined(__ADSP21266__)
# define SIG_SP4        19
#endif
# define SIG_PP         20
# define SIG_GPTMR1     21

# define SIG_DAIL       23

# define SIG_GPTMR2     25
# define SIG_SPIL       26



# define SIG_CB7        30
# define SIG_CB15       31
# define SIG_TMZ        32
# define SIG_FIX        33
# define SIG_FLTO       34
# define SIG_FLTU       35
# define SIG_FLTI       36
# define SIG_EMUL       37
# define SIG_USR0       38
# define SIG_USR1       39
# define SIG_USR2       40
# define SIG_USR3       41

# define ___SIG_FIRST_INTERRUPT SIG_IICDI
# define ___SIG_LAST_HARDWARE_INT SIG_USR3
#endif

/*****************************************************************************/

#if defined(__2136x__)
# define SIG_IICDI      2       // IRPTL
# define SIG_SOVF       3       // IRPTL
# define SIG_TMZ0       4       // IRPTL

# define SIG_BKP        6       // IRPTL

# define SIG_IRQ2       8       // IRPTL
# define SIG_IRQ1       9       // IRPTL
# define SIG_IRQ0       10      // IRPTL
# define SIG_P0         11      // IRPTL  - DAIH
# define SIG_P1         12      // IRPTL  - SPIH
# define SIG_P2         13      // IRPTL  - GPTMR0
# define SIG_P3         14      // IRPTL  - SP1
# define SIG_P4         15      // IRPTL  - SP3
# define SIG_P5         16      // IRPTL  - SP5
# define SIG_P6         17      // LIRPTL - SP0
# define SIG_P7         18      // LIRPTL - SP2
# define SIG_P8         19      // LIRPTL - SP4
# define SIG_P9         20      // LIRPTL - PP
# define SIG_P10        21      // LIRPTL - GPTMR1
                                // LIRPTL
# define SIG_P12        23      // LIRPTL - DAIL
# define SIG_P13        24      // LIRPTL - PWM
                                // IRPTL
# define SIG_P15        26      // IRPTL  - DTCP
                                // IRPTL
# define SIG_P17        28      // LIRPTL - GPTMR2
# define SIG_P18        29      // LIRPTL - SPIL
# define SIG_CB7        30      // IRPTL
# define SIG_CB15       31      // IRPTL
# define SIG_TMZ        32      // IRPTL
# define SIG_FIX        33      // IRPTL
# define SIG_FLTO       34      // IRPTL
# define SIG_FLTU       35      // IRPTL
# define SIG_FLTI       36      // IRPTL
# define SIG_EMUL       37      // IRPTL
# define SIG_USR0       38      // IRPTL
# define SIG_USR1       39      // IRPTL
# define SIG_USR2       40      // IRPTL
# define SIG_USR3       41      // IRPTL

# define ___SIG_FIRST_INTERRUPT SIG_IICDI
# define ___SIG_LAST_HARDWARE_INT SIG_USR3

#endif

/*****************************************************************************/
#define ___SIG_LAST_INTERRUPT  ___SIG_LAST_HARDWARE_INT+7

#define SIGABRT (___SIG_LAST_HARDWARE_INT+1)
#define SIGILL  (___SIG_LAST_HARDWARE_INT+2)
#define SIGINT  (___SIG_LAST_HARDWARE_INT+3)
#define SIGSEGV (___SIG_LAST_HARDWARE_INT+4)
#define SIGTERM (___SIG_LAST_HARDWARE_INT+5)
#define SIGALRM SIG_TMZ    /* Software signal raised by timer */
#define SIGFPE  (___SIG_LAST_HARDWARE_INT+7)


#define SIG_DFL ((void (*)(int))0x01)
#define SIG_ERR ((void (*)(int))0x02)
#define SIG_IGN ((void (*)(int))0x03)


#if defined(__ECC__)
/* Hide these definitions from assembly-language users in runtime support */

typedef int sig_atomic_t;

# if defined(__cplusplus)
extern "C" {
# endif

void (*signal(int _sig, void (*func)(int))) (int);
void (*signalf(int _sig, void (*func)(int))) (int);
void (*signals(int _sig, void (*func)(int))) (int);
void (*signalcb(int _sig, void (*func)(int))) (int);
void (*signalss(int _sig, void (*func)(int))) (int);

void (*signalnsm(int _sig, void (*func)(int))) (int);
void (*signalfnsm(int _sig, void (*func)(int))) (int);
void (*signalsnsm(int _sig, void (*func)(int))) (int);
void (*signalcbnsm(int _sig, void (*func)(int))) (int);
void (*signalssnsm(int _sig, void (*func)(int))) (int);

void (*interrupt(int _sig, void (*func)(int))) (int);
void (*interruptf(int _sig, void (*func)(int))) (int);
void (*interrupts(int _sig, void (*func)(int))) (int);
void (*interruptcb(int _sig, void (*func)(int))) (int);
void (*interruptss(int _sig, void (*func)(int))) (int);

void (*interruptnsm(int _sig, void (*func)(int))) (int);
void (*interruptfnsm(int _sig, void (*func)(int))) (int);
void (*interruptsnsm(int _sig, void (*func)(int))) (int);
void (*interruptcbnsm(int _sig, void (*func)(int))) (int);
void (*interruptssnsm(int _sig, void (*func)(int))) (int);

int raise(int);
int raisensm(int);

int clear_interrupt(int _sig);

# if defined(__cplusplus)
}
# endif

#endif /* __ECC__ */

#endif /* __SIGNAL_DEFINED */
