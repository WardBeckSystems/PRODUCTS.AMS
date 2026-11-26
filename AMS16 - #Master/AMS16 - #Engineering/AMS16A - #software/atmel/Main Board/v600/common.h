#ifndef __COMMON_H
#define __COMMON_H

/*****************************************************************************/
#define YES					1
#define NO					0

#define NO_LOCK				0
#define LOCK				1

#define ERROR				0
#define OK					1

#define NOT_AVAILABLE		255
/*****************************************************************************/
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

/*****************************************************************************/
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

#define chA	  	  		 			0x41
#define chB	  	  		 			0x42
#define chC	  	  		 			0x43
#define chD	  	  		 			0x44
#define chE  	  		 			0x45
#define chF	  	  		 			0x46
#define chG	  	  		 			0x47
#define chH	  	  		 			0x48
#define chI	  	  		 			0x49
#define chJ	  	  		 			0x4A
#define chK	  	  		 			0x4B
#define chL	  	  		 			0x4C
#define chM	  	  		 			0x4D
#define chN	  	  		 			0x4E
#define chO	  	  		 			0x4F
#define chP  	  		 			0x50
#define chQ	  	  		 			0x51
#define chR	  	  		 			0x52
#define chS	  	  		 			0x53
#define chT	  	  		 			0x54
#define chU	  	  		 			0x55
#define chV	  	  		 			0x56
#define chW	  	  		 			0x57
#define chX	  	  		 			0x58
#define chY	  	  		 			0x59
#define chZ	  	  		 			0x5A

#define cha	  	  		 			0x61
#define chb	  	  		 			0x62
#define chc	  	  		 			0x63
#define chd	  	  		 			0x64
#define che	  	  		 			0x65
#define chf	  	  		 			0x66
#define chg	  	  		 			0x67
#define chh	  	  		 			0x68
#define chi	  	  		 			0x69
#define chj	  	  		 			0x6A
#define chk	  	  		 			0x6B
#define chl	  	  		 			0x6C
#define chm	  	  		 			0x6D
#define chn	  	  		 			0x6E
#define cho	  	  		 			0x6F
#define chp	  	  		 			0x70
#define chq	  	  		 			0x71
#define chr	  	  		 			0x72
#define chs	  	  		 			0x73
#define cht	  	  		 			0x74
#define chu	  	  		 			0x75
#define chv	  	  		 			0x76
#define chw	  	  		 			0x77
#define chx	  	  		 			0x78
#define chy	  	  		 			0x79
#define chz	  	  		 			0x7A

#define SPACE						0x20
#define COLON						0x58
#define PLUS						0x2B
#define DOT							0x2E
#define F_SLASH						0x2F
#define DASH						0x2D
#define NULL						0x00
#define OPEN_BRACKET				0x28
#define CLOSED_BRACKET				0x29
#define POUND						0x23
#define EQUAL						0x3D
#define DOLLAR						0x24
#define ACK							0x06
#define PERCENT						0x25
#define QUESTION					0x3F
#define COMMA						0x2C

/*****************************************************************************/
#define BIT_COUNTER  	8

/*****************************************************************************/
#define AES75				1
#define AES110				2
#define ANALOG				3
#define SDI12				4
#define SDI34				5
#define INTERNAL			0

/*****************************************************************************/
#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5
#define MODE6				 6

/*****************************************************************************/
#define GLOBAL_RESET_COUNTER		 	40

/*****************************************************************************/
extern unsigned char input;
extern unsigned char data_sync_verified;
extern unsigned char dolby_mode_active;
extern unsigned char sdi_format;
extern unsigned char CD;
extern unsigned char reset_enable;
extern unsigned char sd_hd;
extern unsigned char smpte;
extern unsigned char volume_level;
extern unsigned char ext_volume_level;
extern unsigned char volume_reset;
extern unsigned char dialnorm_settings;
extern unsigned char input_monitor;
extern unsigned char channel_monitor;
extern unsigned char inputs_selected;
extern unsigned char speaker_mute;
extern unsigned char calibration_data;
extern unsigned char raw_multi_mode;
extern unsigned char summing_mode;
extern unsigned char dolby_mode;
extern unsigned char multi_mode_start_position;
extern unsigned char downmix_settings;
extern unsigned char analog_output1_selector;
extern unsigned char analog_output2_selector;
extern unsigned char analog_output3_selector;
extern unsigned char analog_output4_selector;
extern unsigned char aes_bypass;
extern unsigned char monitor_mode;
extern unsigned char aes8_ltrt;

/*****************************************************************************/
void wait(unsigned int time);
unsigned char INVERT_DATA(unsigned char data);
void waitMillis(unsigned char t);

#endif