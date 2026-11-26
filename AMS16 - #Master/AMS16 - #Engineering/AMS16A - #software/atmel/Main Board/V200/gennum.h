#ifndef __GENNUM_H
#define __GENNUM_H

#define GS1574
#define GS1559
#define GS1531

//Signal bit mask definitions
#define	LED_R_mask 			   BIT2	//PA2
#define	LED_Y_mask			   BIT3 //PA3
#define	lock60_mask			   BIT2	//PD2
#define	CS_60_mask			   BIT1	//PD1
#define	SD_HD_mask			   BIT7	//PD7
#define	CD_MUTE				   BIT4	//PE4
#define	RC_BYP_mask			   BIT7	//PE7
#define	altera_reset 		   BIT2	//PG2
#define	SMPTE_mask			   BIT3	//PG3
#define	BIT20_10_mask		   BIT4	//PG4
#define HD_AUDIO_LOCK_PIN1	   ALTERA14 & BIT7
#define HD_AUDIO_LOCK_PIN2	   ALTERA14 & BIT6

#define SD					0x80
#define HD					0

#define DOLBY				2
#define SD_FORMAT			1
#define HD_FORMAT			2

#define INPUT1				1
#define INPUT2 				2

#define GS1531_LOCK_PORT1	PINC
#define	gs1531_lock_pin1	BIT2

#define GS1574_LOCK_PORT1	PINA
#define	gs1574_lock_pin1	BIT3
#define GS1574_LOCK_PORT2	PINA
#define	gs1574_lock_pin2	BIT4

#define GS1559_CLOCK_LOW		PORTB &= ~BIT3
#define GS1559_CLOCK_HIGH		PORTB |= BIT3
#define GS1559_DATA_WRITE_LOW	PORTC &= ~BIT7
#define GS1559_DATA_WRITE_HIGH	PORTC |= BIT7
#define GS1559_CS_LOW			PORTB &= ~BIT4
#define GS1559_CS_HIGH			PORTB |= BIT4
#define GS1559_DATA_READ		PINC & BIT6

#define GS1531_CLOCK_LOW		PORTB &= ~BIT3
#define GS1531_CLOCK_HIGH		PORTB |= BIT3
#define GS1531_DATA_WRITE_LOW	PORTC &= ~BIT7
#define GS1531_DATA_WRITE_HIGH	PORTC |= BIT7
#define GS1531_CS_LOW			PORTB &= ~BIT5
#define GS1531_CS_HIGH			PORTB |= BIT5
#define GS1531_DATA_READ		PINB & BIT6

#define MUTE_GS1574(PORT, PIN)		 (PORT) |= (PIN)
#define UNMUTE_GS1574(PORT, PIN)	 (PORT) &= ~(PIN)
#define GS1559_INPUT1(PORT, PIN)	 (PORT) |= (PIN)
#define GS1559_INPUT2(PORT, PIN)	 (PORT) &= ~(PIN)
#define READ_GS1574_LOCK_STATUS(PORT, PIN)	((PORT) & (PIN))
#define READ_GS1531_LOCK_STATUS(PORT, PIN)	((PORT) & (PIN))

extern unsigned int gs1531_video_standard;
extern unsigned char gs1559_video_standard;
extern unsigned char gs1559_interlace_progressive;
extern unsigned char gs1559_locked;
extern unsigned char lock59, sd_hd, sdi_format, rc_byp, smpte, dvb_asi;

extern void READ_GS1560_STATUS(void);
extern void PROCESS_SDI_LOCK_STATUS(void);
extern void PROCESS_HD_SD_CONTROL(void);
extern void READ_GS1559_STATUS(void);
extern void PROCESS_SDI_LOCK_STATUS(void);
extern void PROCESS_HD_SD_CONTROL(void);
extern void GS1531_WRITE(unsigned int address, unsigned int data);
extern void GS1559_WRITE(unsigned int address, unsigned int data);
extern unsigned char GS1559_READ(unsigned int address);
extern unsigned char GS1531_READ(unsigned int address);
extern void GS1531_READ_REGISTER(void);
extern void GS1559_READ_REGISTER(void);
extern void GS1559_WRITE_REGISTER(void);

extern unsigned char CD;

#endif

