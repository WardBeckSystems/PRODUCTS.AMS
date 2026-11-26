#ifndef __SHARC_H
#define __SHARC_H

#define SHARC_RESET_PORT	PORTD
#define	sharc_reset 		BIT7

extern void init_SHARC(void);
void SHARC_RESET(unsigned int delay);


#endif
