#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.

#include "common.h"
#include "dolby.h"

unsigned char Dolby_card_status = NO;
unsigned int dolby_counter = 0;
unsigned char Dolby_card_installed = NO;
unsigned char reset_enable = NO;
unsigned char reset_counter = RESET_CONSTANT;
unsigned char dolby_error_check_complete = NO;
unsigned int dolby_audio_cat_not_error_counter = 0;
unsigned int dolby_audio_cat_error_counter = 0;
unsigned char dolby_audio_cat_error = NO;

unsigned char cat_error_counter = 0;

void RESET_DOLBY(void)
{
   if (Dolby_card_status == ERROR)
   { 
      if (dolby_counter <= (DOLBY_LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	     dolby_counter++;			  // increment counter
	  else
	  {
         Dolby_card_installed = NO;	  	  // system is not locked
	 	 dolby_counter = 0;
		 Dolby_card_status = OK;			  //reset counters and status
		 CAT_RESET;
		 //ALTERA_read_write();
		 reset_enable = YES;
		 reset_counter = RESET_CONSTANT;
	  }
   }
   else if (Dolby_card_status == OK)
   { 
      Dolby_card_installed = YES;	  	 //system is locked
   }
   else
   { 
      Dolby_card_installed = YES;	  	// system is locked
	  dolby_counter = 0;	  		//restart counter
   }	
}


void DOLBY_DECODER_STATUS(void)
{
   if ((DOLBY_INSTALLED) != NO)
      Dolby_card_status = OK;
   else
      Dolby_card_status = ERROR;
 
   RESET_DOLBY();
}

void DOLBY_CAT552_AUDIO_ERROR_CHECK(void)
{
   if (dolby_error_check_complete == NO)
   {
      if ((DOLBY_AUDIO_CAT_ERROR_FLAG) != NO)
	  {
	     dolby_audio_cat_not_error_counter = 0;
	     if (dolby_audio_cat_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	 	   dolby_audio_cat_error_counter++;
	     else
		 {
	 	    dolby_audio_cat_error = YES;
		    dolby_audio_cat_error_counter = 0;
		    dolby_error_check_complete = YES;
		    //ERROR_LED_ON;
		    cat_error_counter = YES;
	     }
	  }
      else
	  {
 	     dolby_audio_cat_error_counter = 0;
	     if (dolby_audio_cat_not_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	 	    dolby_audio_cat_not_error_counter++;
	     else
		 {
	 	    dolby_audio_cat_error = NO;
		    dolby_audio_cat_not_error_counter = 0;
		    dolby_error_check_complete = YES;
		 }
	  }
   }
}

void RESET_COUNTER(void)
{
   if ((reset_enable == YES) && (reset_counter != 0))
   {
      reset_counter--;
   }
   else
   {
      if (reset_enable == YES)
	  {
   	     reset_enable = NO;
	     //reset_552 = 0xFF;
	     CAT_NORMAL_OPERATION;
	     dolby_error_check_complete = NO;
	  }
   }
}
 