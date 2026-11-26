#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define BIT7				0x80
#define BIT6				0x40
#define BIT5				0x20
#define BIT4				0x10
#define BIT3				0x08
#define BIT2				0x04
#define BIT1				0x02
#define BIT0				0x01

#define DISPLAY_MASK		 0xF8

#define NOT_SIEMENS_FLASH			PORTD &= ~BIT7
#define SIEMENS_FLASH				PORTD |= BIT7

#define NOT_SIEMENS_RESET			PORTD &= ~BIT6
#define SIEMENS_RESET				PORTD |= BIT6

#define NOT_SIEMENS_WRITE			PORTE &= ~BIT6
#define SIEMENS_WRITE				PORTE |= BIT6

#define NOT_SIEMENS_CHIPENABLE		PORTE &= ~BIT4
#define SIEMENS_CHIPENABLE			PORTE |= BIT4

#define NOT_SIEMENS_READ			PORTE &= ~BIT7
#define SIEMENS_READ				PORTE |= BIT7

#define UDC1						0x10
#define UDC2						0x18
#define UDC3						0x1C
#define UDC4						0x1E
#define UDC5						0x1F

void SIEMENS8_lcd_initialization(void);
void SIEMENS8_lcd_display(char *data1);
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data);

// from common.c

extern void wait_ms(int time);

/****************************************************************/
void SIEMENS8_lcd_initialization(void)
{
	 SIEMENS_RESET;		// RESET is high					  
	 SIEMENS_CHIPENABLE;	// CE is high		
	 SIEMENS_WRITE;		// ~WR IS HIGH
	 SIEMENS_READ;			// ~RD IS HIGH		
	 SIEMENS_FLASH;		// FL IS HIGH	  
	 NOT_SIEMENS_RESET;	// RESET is LOW					  
	 
	 wait_ms(10);
	 
	 SIEMENS_RESET;		// RESET is HIGH	
	 
	 wait_ms(1);	  
	 
 	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	 PORTG |= 0x10;		// A4 is high					  
	 PORTG &= ~0x08;	// A3 is low					  
	 
	 PORTC = 0x00;			// Control word

 	 NOT_SIEMENS_WRITE;	// WR is low					  
	 NOP();
	 SIEMENS_WRITE;		// WR is high					  

 	 SIEMENS_CHIPENABLE;		// CE is low
	 
	 SIEMENS8_UDC_CREATOR(1, UDC1);	// create character for UDC1
	 SIEMENS8_UDC_CREATOR(2, UDC2);	// create character for UDC2
	 SIEMENS8_UDC_CREATOR(3, UDC3);	// create character for UDC3
	 SIEMENS8_UDC_CREATOR(4, UDC4);	// create character for UDC4
	 SIEMENS8_UDC_CREATOR(5, UDC5);	// create character for UDC5
	 					  
}
/****************************************************************/
/*	This is the section for the SIEMENS display subroutines  */
/****************************************************************/
void SIEMENS8_lcd_display(char *data1)
{
 unsigned char address_counter1=0;
 
	// insert lcd_display here
	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	 
	 while (*data1) {
	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
		 data1++;
		 address_counter1++;
		 }
	
	 SIEMENS_CHIPENABLE;		// CE is low					  

}
	 
/***************************************************************/
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter)
{
 	 
	 //PORTG = DISPLAY_MASK; 
	 PORTG = address_counter | DISPLAY_MASK; //RAM address
	 
	 PORTC = data;		// DATA word

 	 NOT_SIEMENS_WRITE;	// WR is low					  
	 NOP();
	 SIEMENS_WRITE;		// WR is high					  

 	 
}
/***************************************************************/
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row)
{
 SIEMENS_RESET;			// RESET HIGH
 SIEMENS_FLASH;			// FLASH HIGH
 NOT_SIEMENS_CHIPENABLE; // CE is low
 
 PORTG = 0x00;		    // A4=0, A3=0					  
 
 PORTC = udc_number;	// SELECT UDC-X
 
 NOT_SIEMENS_WRITE;		// WR is low					  
 NOP();
 SIEMENS_WRITE;			// WR is high					  

 SIEMENS_CHIPENABLE;	// CE is high
 
 SIEMENS8_ROW_CREATOR(udc_row); // create 7 numbers
}
/*****************************************************************/
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data)
{
 unsigned char i = 0;
 
 while (i < 7){
 	   SIEMENS_RESET;			// RESET HIGH
 	   SIEMENS_FLASH;			// FLASH HIGH
 	   NOT_SIEMENS_CHIPENABLE; 	   // CE is low
 
 	   PORTG = 0x08 + i;		   // A4=0, A3=1
	   
 	   PORTC = udc_row_data;	   // SELECT UDC-1
 
 	   NOT_SIEMENS_WRITE;		   // WR is low					  
 	   NOP();
 	   SIEMENS_WRITE;			   // WR is high					  

 	   SIEMENS_CHIPENABLE;		   // CE is high
	   i++;
	   }
}

/*** THIS IS THE END OF THE SIEMENS LCD DISPLAY SUBROUTINES ******/

