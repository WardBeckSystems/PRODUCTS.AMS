#ifndef __SHARC_H
#define __SHARC_H

/*****************************************************************************/
#define SHARC_RESET_PORT	PORTD
#define	sharc_reset 		BIT7

/*****************************************************************************/
void SHARC_RESET(unsigned int delay);

#endif
