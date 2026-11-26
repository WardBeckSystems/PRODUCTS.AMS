#include "common.h"

unsigned char INVERT_DATA(unsigned char data);
void wait(int time);

/**************************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/***************************************************************/
void wait(int time)
{
	while(time){
		WDR();
		time--;
		}
			  
}	 
