#ifndef __DOLBY_H
#define __DOLBY_H

#define CAT1					0
#define CAT2					1
#define NO_CAT					0

#define ERROR				0
#define OK					1

#define LORO						1
#define LTRT						0

#define DOLBY_INSTALLED	       		 	PING & BIT4
#define DOLBY_LOCK_COUNTER				2000
#define RESET_CONSTANT					200
#define DOLBY_ERROR_COUNTER				 2000
#define DOLBY_AUDIO_CAT_ERROR_FLAG 		 PING & BIT3
#define DOLBY_CAT_AUDIO_ERROR_COUNTER	 1000
#define DOLBY_AUDIO_SILENCE_ERROR_FLAG 	 ALTERA2 & BIT6
#define RESET_VECTOR_CONSTANT			 100

#define CAT_RESET						 PORTG &= ~BIT0						 
#define CAT_NORMAL_OPERATION			 PORTG |= BIT0						 

extern unsigned char reset_552;
extern unsigned char Dolby_card_installed;
extern unsigned char dialnorm_enable, pdialnorm_enable;
extern unsigned char dialnorm_settings;
extern unsigned char pDolby_card_installed;
extern unsigned char prologic_disable;
extern unsigned char downmix_type, pdownmix_type;
extern unsigned char reset_enable;

extern unsigned char dolby_audio_cat_error;
extern unsigned int dolby_audio_cat_error_counter;
extern unsigned char dolby_error_check_complete;
extern unsigned int dolby_audio_cat_not_error_counter;
extern unsigned char cat_error_counter;
extern unsigned char reset_counter;

extern void RESET_DOLBY(void);
extern void DOLBY_DECODER_STATUS(void);
extern void RESET_COUNTER(void);
extern void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);

#endif

