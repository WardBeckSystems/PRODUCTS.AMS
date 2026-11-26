//AMS8-5 

#ifndef __AMS85_H
#define __AMS85_H

#define BIT2	 0x04
#define BIT0	 0x01
#define BIT1	 0x02
#define BIT7	 0x80

//shift leds
#define SHIFT_STROBE_LOW			PORTA &= ~BIT2
#define SHIFT_STROBE_HIGH			PORTA |= BIT2
#define SHIFT_CLOCK_LOW				PORTA &= ~BIT0
#define SHIFT_CLOCK_HIGH			PORTA |= BIT0
#define SHIFT_DATA_WRITE_LOW		PORTA &= ~BIT1
#define SHIFT_DATA_WRITE_HIGH		PORTA |= BIT1
#define BIT_COUNTER					8

extern void SHIFT_OUT(unsigned char data_out);
extern void SHIFT_OUT_LEDS(void);

#endif
