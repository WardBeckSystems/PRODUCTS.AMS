#ifndef __DOLBY_H
#define __DOLBY_H

/*****************************************************************************/
#define CAT_RESET						 PORTG &= ~BIT0						 
#define CAT_NORMAL_OPERATION			 PORTG |= BIT0						 

#define DOLBY_INSTALLED	       		 	PING & BIT4

#define DOLBY_AUDIO_CAT_ERROR_FLAG 		 PING & BIT3
/*****************************************************************************/
#define RESET_CONSTANT					200
#define DOLBY_LOCK_COUNTER				2000
#define DOLBY_CAT_AUDIO_ERROR_COUNTER	 1000

/*****************************************************************************/
void DOLBY_DECODER_STATUS(void);
void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);
void RESET_COUNTER(void);

#endif
