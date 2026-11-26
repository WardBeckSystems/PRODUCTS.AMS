#ifndef __ALTERA_H
#define __ALTERA_H

#define ALTERA1_read

#define ALTERA_RESET_PORT	PORTG
#define	altera_reset 		BIT2
#define ALTERA9_RESET_PORT	PORTG
#define	altera9_reset 		BIT1

//with respect to the ATMEL
#define STROBE_READ_LOW     	PORTA &= ~BIT1	 	  
#define STROBE_READ_HIGH    	PORTA |= BIT1		 
#define STROBE_WRITE_LOW    	PORTA &= ~BIT0	 	  
#define STROBE_WRITE_HIGH   	PORTA |= BIT0		 
#define ALTERA_CLOCK_LOW    	PORTB &= ~BIT3	 	  
#define ALTERA_CLOCK_HIGH   	PORTB |= BIT3	
#define ALTERA_DATA_READ		PINC & BIT6
#define DATA_READ				PINA & BIT6
#define DATA_READ1				PINA & BIT4
#define DATA_READ2				PINA & BIT3
#define ALTERA_DATA_WRITE_LOW  	PORTA &= ~BIT7
#define ALTERA_DATA_WRITE_HIGH 	PORTA |= BIT7
#define	ALTERA_FSYNCH_LOW		PORTC &= ~BIT7
#define	ALTERA_FSYNCH_HIGH		PORTC |= BIT7
#define ALTERA_WRITE_LOW  		PORTB &= ~BIT5
#define ALTERA_WRITE_HIGH 		PORTB |= BIT5

#define ALTERA_BUFFER			40
//#define ALTERA_BUFFER			60

/* Altera Constants */

#define ALIGNED_DATA0		   chS
#define ALIGNED_DATA1		   chY
#define ALIGNED_DATA2		   chN
#define ALIGNED_DATA3		   chC

#define ALIGNED_DATA		   0xA0
#define ALIGNMENT_MASK		   0xF0
#define RESET_MASK			   0xF0

#define RMCK1				    0x00
#define RMCK2				    0x01
#define RMCK5					0x04
#define RMCK6					0x05

//#define CAT1					BIT0
//#define CAT2					BIT1
//#define NO_CAT					0

#define NO_LOCK_CHIRP_CONSTANT_ON	100
#define NO_LOCK_CHIRP_CONSTANT_OFF	600
#define METADATA_CHIRP_CONSTANT		300

#define ERROR_COUNTER				2000
#define ERROR_COUNTER1				2000


extern unsigned char read_data(void);//read byte from altera , used by altera read
extern unsigned char read_data1(void);//read byte from altera , used by altera read
extern unsigned char read_data2(void);//read byte from altera , used by altera read
extern void write_data(unsigned char data_out);
extern void ALTERA_RESET(unsigned int delay);
extern void ALTERA_read_write(void);
extern void ALTERA_SORT(void);
extern unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
extern void ALTERA_read(void);

extern unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
extern unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
extern unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

extern unsigned char data_sync_verified;

#endif

