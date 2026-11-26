#ifndef __GENNUM_H
#define __GENNUM_H

/*****************************************************************************/
#define MUTE_GS1574(PORT, PIN)		 (PORT) |= (PIN)
#define UNMUTE_GS1574(PORT, PIN)	 (PORT) &= ~(PIN)
#define GS1559_INPUT1(PORT, PIN)	 (PORT) |= (PIN)
#define GS1559_INPUT2(PORT, PIN)	 (PORT) &= ~(PIN)

/*****************************************************************************/
#define SD_FORMAT			1
#define HD_FORMAT			2
/*****************************************************************************/
void PROCESS_SDI_LOCK_STATUS(void);

#endif
