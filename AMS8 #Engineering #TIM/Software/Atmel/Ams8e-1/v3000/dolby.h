#ifndef __DOLBY_H
#define __DOLBY_H

// DEFINITIONS
#define BIT15				0x8000
#define BIT14				0x4000
#define BIT13				0x2000
#define BIT12				0x1000
#define BIT11				0x0800
#define BIT10				0x0400
#define BIT9				0x0200
#define BIT8				0x0100

#define BIT7				0x80
#define BIT6				0x40
#define BIT5				0x20
#define BIT4				0x10
#define BIT3				0x08
#define BIT2				0x04
#define BIT1				0x02
#define BIT0				0x01

#define NO0					0x30
#define NO1					0x31
#define NO2					0x32
#define NO3					0x33
#define NO4					0x34
#define NO5					0x35
#define NO6					0x36
#define NO7					0x37
#define NO8					0x38
#define NO9					0x39

//#define PCM					 0
#define COMPRESSED			 4
#define DOLBY_AC3			 2
#define DOLBY_E				 3

#define PC_DOLBY_AC3		 1
#define PC_DOLBY_E			 28
#define PC_DOLBY_E2			 0x3C

#define CAT1					BIT0
#define CAT2					BIT1
#define NO_CAT					0

#define ERROR				0
#define OK					1

//#define DOLBY_INSTALLED	       	 		 ALTERA16 & BIT6
#define DOLBY_ERROR_COUNTER				 2000
#define DOLBY_AUDIO_CAT_ERROR_FLAG 		 PORTC & BIT0
#define DOLBY_CAT_AUDIO_ERROR_COUNTER	 1000
#define DOLBY_AUDIO_SILENCE_ERROR_FLAG 	 PORTC & BIT1
#define RESET_VECTOR_CONSTANT		100
#define DOLBY_CONSTANT				1

extern unsigned int dolby_error_counter;

extern unsigned char reset_552;
extern unsigned char Dolby_card_installed;
extern unsigned char dialnorm_enable, pdialnorm_enable;
extern unsigned char dialnorm_settings;
extern unsigned char pDolby_card_installed;
extern unsigned char prologic_disable;
extern unsigned char Dolby_card_stable;

extern unsigned char dolby_read;
extern unsigned char dolby_changed;
extern unsigned int  dolby_change_counter;

extern unsigned char dolby_audio_cat_error;
extern unsigned int dolby_audio_cat_error_counter;
extern unsigned char dolby_error_check_complete;
extern unsigned int dolby_audio_cat_not_error_counter;
extern unsigned char cat_error_counter;

extern void RESET_DOLBY(void);
extern void DOLBY_DECODER_STATUS(void);
extern void DOLBY_DECODER_STABILITY(void);
extern void timer3_init(void);
extern void init_DOLBY(void);
extern void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);

#endif

