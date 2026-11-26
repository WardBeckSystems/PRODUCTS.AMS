#ifndef __ALTERA_H
#define __ALTERA_H

/*****************************************************************************/
#define GLOBAL_RESET				PORTB &= ~BIT7
#define NORMAL_OPERATION			PORTB |= BIT7

/*****************************************************************************/
#define	ALTERA_FSYNCH_LOW		PORTC &= ~BIT7
#define	ALTERA_FSYNCH_HIGH		PORTC |= BIT7

#define ALTERA_CLOCK_LOW    	PORTB &= ~BIT3	 	  
#define ALTERA_CLOCK_HIGH   	PORTB |= BIT3	

#define ALTERA_WRITE_LOW  		PORTB &= ~BIT5
#define ALTERA_WRITE_HIGH 		PORTB |= BIT5

#define ALTERA_DATA_READ		PINC & BIT6
/*****************************************************************************/
#define ALTERA_RESET_PORT	PORTG
#define	altera_reset 		BIT2
#define ALTERA9_RESET_PORT	PORTG
#define	altera9_reset 		BIT1

/*****************************************************************************/
#define ALTERA_BUFFER			40

/*****************************************************************************/
#define VOLUME_START_UP		  30
#define FIXED_VOLUME		  61

/*****************************************************************************/
#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255

/*****************************************************************************/
#define ALIGNED_DATA0		   chS
#define ALIGNED_DATA1		   chY
#define ALIGNED_DATA2		   chN
#define ALIGNED_DATA3		   chC

/*****************************************************************************/
#define MUTE_SPEAKERS				PORTB |= BIT4
#define UNMUTE_SPEAKERS				PORTB &= ~BIT4

/*****************************************************************************/
#define ERROR_COUNTER				2000
#define ERROR_COUNTER1				2000
#define AUDIO_SYNC_ERROR_COUNTER	    10
#define SD_CLOCK_PHASE_ERROR_COUNTER 	2

/*****************************************************************************/
void ALTERA_RESET(unsigned int delay);
void ALTERA_SORT(void);
void ALTERA_read_write(void);
unsigned char ALTERA_ALIGNMENT_CHECK(void);
unsigned char AUDIO_SYNC_CHECK(void);
unsigned char SD_CLOCK_PHASE_CHECK(void);
unsigned char isAlteraReady(void);

#endif