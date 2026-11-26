#line 1 "H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c"









#line 1 "C:/icc/include/iom128v.h"




#line 7 "C:/icc/include/iom128v.h"


#line 11 "C:/icc/include/iom128v.h"


#line 14 "C:/icc/include/iom128v.h"


#line 17 "C:/icc/include/iom128v.h"


#line 20 "C:/icc/include/iom128v.h"






























































































































































































































































































































































































































































































































































































































































































































































































#line 11 "H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c"
#line 1 "C:/icc/include/macros.h"






























#line 33 "C:/icc/include/macros.h"











void _StackCheck(void);
void _StackOverflowed(char);




#line 12 "H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c"
































































































































unsigned int switch1, switch2;
unsigned char encoder1_data, encoder2_data;
unsigned char shaft_encoder1, shaft_encoder2;
signed char encoder_action1, encoder_action2;
unsigned char encoder_state1 = 0, encoder_state2_large = 0, encoder_state2_fine = 0;
unsigned char counter = 254, LARGE_change = 0, FINE_change = 1;
unsigned char FINE_counter = 0;
unsigned char BusyFlag;

unsigned int com_counter0, transmit_counter0;
unsigned char uart_data0, uart_tx_data0, uart_received0 = 1, no_com, uart_valid0;
unsigned char buffer_free0 = 1, uart_byte1 = 0;
unsigned char uart_data1, buffer_free1 = 0, uart_received1 = 1, uart_valid1;
unsigned char uart_tx_data1, uart_byte2 = 0;
unsigned int com_counter1, transmit_counter1;
unsigned char level=30, audio=0, volume=30, display, mute_level;

unsigned char backlight=0, backlight_counter;

unsigned char analog=0, digital=1, embedded=0, release1, switch1_counter;
unsigned char mute=0, release2, switch2_counter, screen=0;

unsigned char dolbydigital, dolbye, dolbydigital_display, dolbye_display, PCM=1, NO_LOCK=1;
unsigned char volume_check;
unsigned int activity_counter;

char op_line1[] = {0x57,0x41,0x52,0x44,0x42,0x45,0x43,0x4B,0x20 ,0x53,0x59,0x53,0x54,0x45,0x4D,0x53,0x00};
char op_line2[] = {0x20,0x20,0x20,0x41,0x4D,0x53,0x38,0x20,0x56,0x31,0x2E,0x30,0x30,0x20,0x20,0x20,0x00};
char line1[] =    {0x41,0x75,0x64,0x69,0x6F,0x20,0x20,0x20,0x20 ,0x20,0x56,0x6F,0x6C,0x75,0x6D,0x65,0x00};
char line2[] =    {0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x44,0x31,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00};
char mute_temp[] ={0x20,0x20,0x20,0x20,0x20,0x20,0x4D,0x75,0x74,0x65,0x20,0x20,0x20,0x20,0x20,0x20,0x00};
char line3[] =    {0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x50,0x43,0x4D,0x20,0x20,0x20,0x20,0x20,0x20,0x00};
char line4[] =    {0x20,0x20,0x20,0x20,0x20,0x56,0x6F,0x6C,0x75,0x6D,0x65,0x20,0x20,0x20,0x20,0x20,0x00};
char line5[] =    {0xFF,0xFF,0xFF,0xFF,0xFF,0xFF,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00};











void initialization(void);
void port_init(void);
void watchdog_init(void);
void wait_ms(int time);
void wait_us(int time);



void uart0_init(void);
void uart1_init(void);
void UART0_transmit(unsigned char data);
void UART1_transmit(unsigned char data);
unsigned char UART0_receive(void);
unsigned char UART1_receive(void);
void UART0_flush(void);
void UART1_flush(void);
unsigned char UART0_translate(void);
void UART0_com_check(void);
void UART0_setup(unsigned char audio_status, unsigned char volume_level);
void UART0_trasmit_counter(void);
void UART1_com_check(void);
void UART1_setup(unsigned char volume_level);
void UART1_trasmit_counter(void);
void Bootloader(void);



unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
void TRANSLATE_ENCODER1(unsigned char encoder1);
void TRANSLATE_ENCODER2(unsigned char endcode2);
signed char TEST_ENCODER1(signed char encoder_status);
signed char TEST_ENCODER2(signed char encoder_status);
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);



void OPTREX_lcd_initialization(void);
void OPTREX_lcd_display(char *data1,char *data2);
void OPTREX_lcd_write_init(unsigned char data);
void OPTREX_lcd_write_address(unsigned char data);
void OPTREX_lcd_write_data(unsigned char data);
unsigned char OPTREX_lcd_read(void);
unsigned char OPTREX_busy_check(void);



unsigned char audio_update(unsigned char audio_status);
unsigned char volume_update(unsigned char volume_level);
void duty_cycle(void);
void activity_monitor(void);




void wait_ms(int time)
{
	int i;

	while(time){
	 		  for(i=0;i<100;i++)
 asm("wdr");

			  --time;
			  }

}

void wait_us(int time)
{
	int i;

	while(time){
	 		  for(i=0;i<=1;i++)
 asm("wdr");

			  --time;
			  }

}

void initialization(void)
{



 asm("cli");
(*(volatile unsigned char *)0x5C)  = 0x00;
(*(volatile unsigned char *)0x6D) = 0x00;
 	 port_init();
 	 watchdog_init();
 	 uart0_init();
 	 uart1_init();

(*(volatile unsigned char *)0x55) = 0x00;
(*(volatile unsigned char *)0x54) = 0x00;
(*(volatile unsigned char *)0x6A) = 0x00;
(*(volatile unsigned char *)0x5A) = 0x00;
(*(volatile unsigned char *)0x59) = 0x00;
(*(volatile unsigned char *)0x57) = 0x00;
(*(volatile unsigned char *)0x7D) = 0x00;
 asm("sei");



	 OPTREX_lcd_initialization();



}


void port_init(void)
{

(*(volatile unsigned char *)0x3B) = 0xFF;
(*(volatile unsigned char *)0x3A)  = 0x00;
(*(volatile unsigned char *)0x38) = 0xFF;
(*(volatile unsigned char *)0x37)  = 0xFF;
(*(volatile unsigned char *)0x35) = 0xFF;
(*(volatile unsigned char *)0x34)  = 0x00;
(*(volatile unsigned char *)0x32) = 0xFF;
(*(volatile unsigned char *)0x31)  = 0x04;
(*(volatile unsigned char *)0x23) = 0xFF;
(*(volatile unsigned char *)0x22)  = 0x01;
(*(volatile unsigned char *)0x62) = 0xFF;
(*(volatile unsigned char *)0x61)  = 0xFF;
(*(volatile unsigned char *)0x65) = 0x1F;
(*(volatile unsigned char *)0x64)  = 0xFF;

}





void watchdog_init(void)
{
 asm("wdr");
(*(volatile unsigned char *)0x41) = 0x08;
}







void uart0_init(void)
{
(*(volatile unsigned char *)0x2A) = 0x00;
(*(volatile unsigned char *)0x2B) = 0x00;
(*(volatile unsigned char *)0x95) = 0x06;
(*(volatile unsigned char *)0x29) = 0x1F;
(*(volatile unsigned char *)0x90) = 0x00;
(*(volatile unsigned char *)0x2A) = 0x18;

(*(volatile unsigned char *)0x62) |= 0x08;
(*(volatile unsigned char *)0x62) &= ~0x04;

}








void uart1_init(void)
{
(*(volatile unsigned char *)0x9A) = 0x00;
(*(volatile unsigned char *)0x9B) = 0x00;
(*(volatile unsigned char *)0x9D) = 0x06;
(*(volatile unsigned char *)0x99) = 0x1F;
(*(volatile unsigned char *)0x98) = 0x00;
(*(volatile unsigned char *)0x9A) = 0x18;

(*(volatile unsigned char *)0x62) |= 0x02;
(*(volatile unsigned char *)0x62) &= ~0x01;

}

void OPTREX_lcd_initialization(void)
{
(*(volatile unsigned char *)0x3A)  = 0x00;

(*(volatile unsigned char *)0x38) &= ~0x10;


	 wait_ms(25);

	 OPTREX_lcd_write_init(0x38);

	 wait_ms(25);

	 OPTREX_lcd_write_init(0x38);

	 wait_ms(25);

	 OPTREX_lcd_write_init(0x38);
	 OPTREX_lcd_write_address(0x38);
	 OPTREX_lcd_write_address(0x08);
	 OPTREX_lcd_write_address(0x01);
	 OPTREX_lcd_write_address(0x06);
	 OPTREX_lcd_write_address(0x0C);
}





void OPTREX_lcd_display(char *data1,char *data2)
{


	 while (*data1) {
	 	 OPTREX_lcd_write_data(*data1);
		 ++data1;
		 }

	 OPTREX_lcd_write_address(0xC0);

	 while (*data2){
	 	 OPTREX_lcd_write_data(*data2);
		 ++data2;
		 }

	 OPTREX_lcd_write_address(0x80);
}


void OPTREX_lcd_write_init(unsigned char data)
{


(*(volatile unsigned char *)0x38) = 0x00;

(*(volatile unsigned char *)0x3B) = data;
(*(volatile unsigned char *)0x38) = 0x20;

 asm("nop");
 asm("nop");

(*(volatile unsigned char *)0x38) = 0x00;
}

void OPTREX_lcd_write_address(unsigned char data)
{
 	 BusyFlag = OPTREX_busy_check();

	 while (BusyFlag == 1){
 asm("wdr");
		   BusyFlag = OPTREX_busy_check();
		   }

(*(volatile unsigned char *)0x38) = 0x00;

(*(volatile unsigned char *)0x3B) = data;

(*(volatile unsigned char *)0x38) = 0x20;
 asm("nop");
 asm("nop");
(*(volatile unsigned char *)0x38) = 0x00;

}

void OPTREX_lcd_write_data(unsigned char data)
{
 	 BusyFlag = OPTREX_busy_check();

	 while (BusyFlag == 1){
 asm("wdr");
		   BusyFlag = OPTREX_busy_check();
		   }

 	 if (BusyFlag == 0){
(*(volatile unsigned char *)0x38) = 0x80;

(*(volatile unsigned char *)0x3B) = data;

(*(volatile unsigned char *)0x38) = 0xA0;
 asm("nop");
 asm("nop");
(*(volatile unsigned char *)0x38) = 0x80;

		}

}


unsigned char OPTREX_lcd_read(void)
{
 unsigned char data;

(*(volatile unsigned char *)0x38) = 0x40;
(*(volatile unsigned char *)0x38) = 0x60;

	 data =(*(volatile unsigned char *)0x39);

(*(volatile unsigned char *)0x38) = 0x40;

	 return data;
}

unsigned char OPTREX_busy_check(void)
{
 unsigned char i, BF;

(*(volatile unsigned char *)0x3A) = 0x00;

(*(volatile unsigned char *)0x38) = 0x40;
(*(volatile unsigned char *)0x38) = 0x60;

 asm("nop");
 asm("nop");
	 i =(*(volatile unsigned char *)0x39);

(*(volatile unsigned char *)0x38) = 0x40;

	 if ((i & 0x80) == 0)
	 	   BF = 0;
	 else
	 	   BF = 1;

(*(volatile unsigned char *)0x3A) = 0xFF;

 return BF;
}






void UART0_transmit(unsigned char data)
{


	 if (buffer_free0 == 0){
		if (((*(volatile unsigned char *)0x2B) & 0x20) != 0){

(*(volatile unsigned char *)0x2C) = data;
		   buffer_free0 = 1;
		   }
	}
}

unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;



	if (((*(volatile unsigned char *)0x2B) & 0x80) != 0){

		if (((*(volatile unsigned char *)0x2B) & 0x1C) == 0){
		   i =(*(volatile unsigned char *)0x2C);
		   uart_received0 = 1;
		   }
		else
			dummy =(*(volatile unsigned char *)0x2C);
	}
 return i;
}

void UART0_flush(void)
{
	 unsigned char dummy;



	 while (((*(volatile unsigned char *)0x2B) & 0x80) == 0) dummy =(*(volatile unsigned char *)0x2C);

}

void Bootloader(void)
{
 asm("call 0xFC00")
}


unsigned char UART0_translate(void)
{
 int i;
 unsigned char uartvalid;

 if (uart_received0 == 1){
 	if (uart_data0 == 0x50)
 	   Bootloader();



	uartvalid = 1;
	uart_received0 = 0;
    com_counter0 = 0;



	for (i=0;i< 17;i++)
		*(line3 + i) = 0x20;

		PCM = 1;

	switch(uart_data0 & 0x70){
	   case 0:
	   	  *(line3 + 4) = 0x44;
		  *(line3 + 5) = 0x44;
		  dolbydigital = 1;
		  dolbye = 0;
		  break;
	   case 0x60:
		  *(line3 + 1) = 0x44;
		  *(line3 + 2) = 0x4F;
		  *(line3 + 3) = 0x4C;
		  *(line3 + 4) = 0x42;
		  *(line3 + 5) = 0x59;
		  *(line3 + 7) = 0x45;
		  dolbydigital = 0;
		  dolbye = 1;
		  break;
	   case 0x40:
		  *(line3 + 1) = 0x44;
		  *(line3 + 2) = 0x4F;
		  *(line3 + 3) = 0x4C;
		  *(line3 + 4) = 0x42;
		  *(line3 + 5) = 0x59;
		  *(line3 + 7) = 0x45;
		  dolbydigital = 0;
		  dolbye = 1;
		  break;
		case 0x50:
		  *(line3 + 1) = 0x44;
		  *(line3 + 2) = 0x4F;
		  *(line3 + 3) = 0x4C;
		  *(line3 + 4) = 0x42;
		  *(line3 + 5) = 0x59;
		  *(line3 + 7) = 0x45;
		  dolbydigital = 0;
		  dolbye = 1;
		  break;
		default:
		  if ((uart_data0 & 0x01) == 0){
		   	   *(line3 + 4) = 0x4E;
		  	   *(line3 + 5) = 0x4F;
		  	   *(line3 + 7) = 0x4C;
		  	   *(line3 + 8) = 0x4F;
		  	   *(line3 + 9) = 0x43;
			   *(line3 + 10) = 0x4B;

			   if (dolbydigital || dolbye || (!NO_LOCK))
		  	   	  OPTREX_lcd_display(line3,line2);

			   dolbydigital = 0;
		  	   dolbye = 0;
		  	   dolbydigital_display = 0;
		  	   dolbye_display = 0;
		  	   PCM = 0;
			   NO_LOCK = 1;
			   }
		  else{
		  	   *(line3 + 7) = 0x50;
		  	   *(line3 + 8) = 0x43;
		  	   *(line3 + 9) = 0x4D;

		   	   if (dolbydigital || dolbye || NO_LOCK)
		  	   	  OPTREX_lcd_display(line3,line2);

		  		dolbydigital = 0;
		  		dolbye = 0;
		  		dolbydigital_display = 0;
		  		dolbye_display = 0;
		  		PCM = 0;
				NO_LOCK = 0;
				}
			}
	switch(uart_data0 & 0x0E){
	   	case 0:
	   	  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x33;
		  	 *(line3 + 8) = 0x2F;
			 *(line3 + 9) = 0x32;
		  	 *(line3 + 10) = 0x4C;
			 NO_LOCK = 0;
			 if (dolbydigital_display != 1){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 1;
				dolbye_display = 0;
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x35;
		  	 *(line3 + 12) = 0x2E;
			 *(line3 + 13) = 0x31;
		  	 NO_LOCK = 0;
			 if (dolbye_display != 1){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 1;
				dolbydigital_display = 0;
				}
			}
		  break;
	    case 0x02:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x33;
		  	 *(line3 + 8) = 0x2F;
			 *(line3 + 9) = 0x32;
		  	 NO_LOCK = 0;
			 if (dolbydigital_display != 2){
			 	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 2;
				dolbye_display = 0;
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 9) = 0x35;
		  	 *(line3 + 10) = 0x2E;
			 *(line3 + 11) = 0x31;
		  	 *(line3 + 12) = 0x2B;
			 *(line3 + 13) = 0x32;
			 NO_LOCK = 0;
			 if (dolbye_display != 2){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 2;
				dolbydigital_display = 0;
				}
			}
		  break;
		case 0x04:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x33;
		  	 *(line3 + 8) = 0x2F;
			 *(line3 + 9) = 0x31;
		  	 NO_LOCK = 0;
			 if (dolbydigital_display != 3){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 3;
				dolbye_display = 0;
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 9) = 0x35;
		  	 *(line3 + 10) = 0x2E;
			 *(line3 + 11) = 0x31;
		  	 *(line3 + 12) = 0x2B;
			 *(line3 + 13) = 0x31;
			 *(line3 + 14) = 0x2B;
			 *(line3 + 15) = 0x31;
		  	 NO_LOCK = 0;
			 if (dolbye_display != 3){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 3;
				dolbydigital_display = 0;
				}
			}
		  break;
		case 0x06:
	   	  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x32;
		  	 *(line3 + 8) = 0x2F;
			 *(line3 + 9) = 0x30;
		  	 NO_LOCK = 0;
			 if (dolbydigital_display != 4){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 4;
				dolbye_display = 0;
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x34;
			 *(line3 + 12) = 0x78;
		  	 *(line3 + 13) = 0x32;
			 NO_LOCK = 0;
			 if (dolbye_display != 4){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 4;
				dolbydigital_display = 0;
				}
			}
		  break;
	    case 0x08:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x32;
		  	 *(line3 + 8) = 0x2F;
			 *(line3 + 9) = 0x30;
		  	 NO_LOCK = 0;
			 if (dolbydigital_display != 5){
			 	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 5;
				dolbye_display = 0;
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x33;
			 *(line3 + 12) = 0x78;
		  	 *(line3 + 13) = 0x32;
			 NO_LOCK = 0;
			 if (dolbye_display != 5){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 5;
				dolbydigital_display = 0;
				}
			}
		  break;
		case 0x0A:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x31;
		  	 *(line3 + 8) = 0x2B;
			 *(line3 + 9) = 0x31;
		  	 NO_LOCK = 0;
			 if (dolbydigital_display != 6){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 6;
				dolbye_display = 0;
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x38;
		  	 *(line3 + 12) = 0x78;
			 *(line3 + 13) = 0x31;
			 NO_LOCK = 0;
			 if (dolbye_display != 6){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 6;
				dolbydigital_display = 0;
				}
			}
		  break;
		case 0x0C:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x31;
		  	 *(line3 + 8) = 0x2F;
			 *(line3 + 9) = 0x30;
		  	 NO_LOCK = 0;
			 if (dolbydigital_display != 7){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 7;
				dolbye_display = 0;
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 11) = 0x36;
		  	 *(line3 + 12) = 0x78;
			 *(line3 + 13) = 0x31;
			 NO_LOCK = 0;
			 if (dolbye_display != 7){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 7;
				dolbydigital_display = 0;
				}
			}
		  break;
		default:
		  if (dolbydigital && PCM){
		  	 *(line3 + 7) = 0x4F;
		  	 *(line3 + 8) = 0x54;
			 *(line3 + 9) = 0x48;
		  	 *(line3 + 10) = 0x45;
		  	 *(line3 + 11) = 0x52;
		  	 NO_LOCK = 0;
			 if (dolbydigital_display != 8){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbydigital_display = 8;
				dolbye_display = 0;
				}
			 }
		  if (dolbye && PCM){
		  	 *(line3 + 9) = 0x4F;
		  	 *(line3 + 10) = 0x54;
		  	 *(line3 + 11) = 0x48;
		  	 *(line3 + 12) = 0x45;
			 *(line3 + 13) = 0x52;
		  	 NO_LOCK = 0;
			 if (dolbye_display != 8){
			  	OPTREX_lcd_display(line3,line2);
		  		dolbye_display = 8;
				dolbydigital_display = 0;
				}
			}
		 }
	}
	else




	   uartvalid = 0;


 return uartvalid;
}

void UART0_com_check(void)
{
 if (uart_valid0 == 0){
 	if (com_counter0 != 3000)
	   ++com_counter0;
	else{
	   com_counter0 = 0;
	   buffer_free0 = 1;
	   uart_valid0 = 1;
	   uart_byte1 = 0;
	   UART0_setup(audio, volume);
	   uart_valid0 = 0;

#line 902 "H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c"
	 	}
	}
}

void UART0_transmit_counter(void)
{
 if (buffer_free0 == 0){
 	if (transmit_counter0 != 500)
	   ++transmit_counter0;
	else{
	   transmit_counter0 = 0;
	   uart_received0 = 0;
	   UART0_transmit(uart_tx_data0);
		  }
	}
}

void UART0_setup(unsigned char audio_status, unsigned char volume_level)
{
 if (uart_byte1 == 0 && buffer_free0 == 1 && uart_valid0 == 1){
 	uart_tx_data0 = 0;
	uart_tx_data0 = uart_tx_data0 | audio_status;
	if (digital == 1)
	   uart_tx_data0 |= 0x10;
	if (embedded == 1)
	   uart_tx_data0 |= 0x30;
	 uart_tx_data0 |= 0xC0;
	 buffer_free0 = 0;
	 uart_byte1 = 1;

	 }
 else if (uart_byte1 == 1 && buffer_free0 == 1 && uart_valid0== 1){
 	 uart_tx_data0 = 0;
	 uart_tx_data0 = uart_tx_data0 | volume_level;
	 buffer_free0 = 0;
	 uart_byte1 = 0;

	 }
}






void UART1_transmit(unsigned char data)
{


	 if (buffer_free1 == 0){
		if (((*(volatile unsigned char *)0x9B) & 0x20) != 0){

(*(volatile unsigned char *)0x9C) = data;
		   buffer_free1 = 1;
		   }
	}
}


unsigned char UART1_receive(void)
{
 unsigned char i;
 unsigned char dummy;



	if (((*(volatile unsigned char *)0x9B) & 0x80) != 0){

		if (((*(volatile unsigned char *)0x9B) & 0x1C) == 0){
		   i =(*(volatile unsigned char *)0x9C);
		   uart_received1 = 1;
		   }
		else
			dummy =(*(volatile unsigned char *)0x9C);
	}
 return i;
}

void UART1_flush(void)
{
	 unsigned char dummy;



	 while (((*(volatile unsigned char *)0x9B) & 0x80) == 0) dummy =(*(volatile unsigned char *)0x9C);

}

void UART1_transmit_counter(void)
{
 if (buffer_free1 == 0){
 	if (transmit_counter1 != 250)
	   ++transmit_counter1;
	else{
	   transmit_counter1 = 0;
	   uart_received1 = 0;
	   UART1_transmit(uart_tx_data1);

	   buffer_free1 = 1;
	   uart_valid1 = 1;
	   UART1_setup(level);
	  }
	}
}

void UART1_setup(unsigned char volume_level)
{
 if (uart_byte2 == 0 && buffer_free1 == 1 && uart_valid1 == 1){
 	uart_tx_data1 = 0;
	uart_tx_data1 = uart_tx_data1 | 0xFF;
	 buffer_free1 = 0;
	 uart_byte2 = 1;
	 }
 else if (uart_byte2 == 1 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;
	 uart_tx_data1 = uart_tx_data1 | 0x05;
	 buffer_free1 = 0;
	 uart_byte2 = 2;
	 }
 else if (uart_byte2 == 2 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;
	 uart_tx_data1 = uart_tx_data1 | 0x00;
	 buffer_free1 = 0;
	 uart_byte2 = 3;
	 }
 else if (uart_byte2 == 3 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;
	 uart_tx_data1 = uart_tx_data1 | 0x01;
	 buffer_free1 = 0;
	 uart_byte2 = 4;
	 }
 else if (uart_byte2 == 4 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;
	 uart_tx_data1 = uart_tx_data1 | volume_level;
	 buffer_free1 = 0;
	 uart_byte2 = 5;
	 }
else if (uart_byte2 == 5 && buffer_free1 == 1 && uart_valid1 == 1){
 	 uart_tx_data1 = 0;
	 uart_tx_data1 = uart_tx_data1 | 0xAA;
	 buffer_free1 = 0;
	 uart_byte2 = 0;
	 }
}


void UART1_com_check(void)
{
 if (uart_valid1 == 0){
 	if (com_counter1 != 3000)
	   ++com_counter1;
	else{
	   com_counter1 = 0;






#line 1068 "H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c"
	 	}
	}
}






unsigned char READ_ENCODER1(void)
{
	 unsigned char i;



	 i =(*(volatile unsigned char *)0x33);

	 return i;
}

void TRANSLATE_ENCODER1(unsigned char encoder1)
{
	 if ((encoder1 & 0x04) == 0){
	 	if (release1 == 0 && switch1 == 0){
		   switch1 = 1;


#line 1104 "H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c"
		   if (analog == 1){
		   	  *(line2 + 8 - 1) = 0x44;
			  *(line2 + 8) = 0x31;
			  digital = 1;
			  analog = 0;
			  audio = 0;
			  OPTREX_lcd_display(line3,line2);
			  screen = 0;
			  }
		   else if (digital == 1){
		   	  *(line2 + 8 - 1) = 0x53;
			  *(line2 + 8) = 0x31;
			  OPTREX_lcd_display(line3,line2);
			  audio = 0;
			  embedded = 1;
			  digital = 0;
			  screen = 0;
			  }
		   else if (embedded == 1){
		 	  *(line2 + 8 - 1) = 0x41;
			  *(line2 + 8) = 0x31;
			  audio = 0;
			  OPTREX_lcd_display(line3,line2);
			  embedded = 0;
			  analog = 1;
			  screen = 0;
			  }
		  }
		}
	 	else{

			if (switch1 == 1)
		   	   release1 = 1;
		}
}

void DEBOUNCE_ENCODER1(void)
{
 if (release1 == 1){
 	if (switch1_counter < 255)
	   ++switch1_counter;
	else{
		switch1_counter = 0;
		release1 = 0;
		switch1 = 0;
		}
	}
}

void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
{
	 switch (encoder1 & 0x03){
	 case 0:
	 	shaft_encoder1 = 0;
		break;
	 case 1:
	 	shaft_encoder1 = 2;
		break;
	 case 2:
	 	shaft_encoder1 = 1;
		break;
	 default:
	 	shaft_encoder1 = 3;
		}
}

void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
{


	 switch (encoder_state1+shaft){
	 case 0:
	 	  encoder_state1 = 0;
		  break;
	 case 1:
	 	  encoder_state1 = 20;
		  break;
	 case 2:
	 	  encoder_state1 = 8;
		  encoder_action1 = 1;
		  break;
	 case 3:
	 	  encoder_state1 = 0;
		  break;


	 case 4:
	 	  encoder_state1 = 0;
		  break;
	 case 5:
	 	  encoder_state1 = 4;
		  break;
	 case 6:
	 	  encoder_state1 = 4;
		  break;
	 case 7:
	 	  encoder_state1 = 28;
		  break;


	 case 8:
	 	  encoder_state1 = 16;
		  break;
	 case 9:
	 	  encoder_state1 = 8;
		  break;
	 case 10:
	 	  encoder_state1 = 8;
		  break;
	 case 11:
	 	  encoder_state1 = 12;
		  break;


	 case 12:
	 	  encoder_state1 = 12;
		  break;
	 case 13:
	 	  encoder_state1 = 4;
		  break;
	 case 14:
	 	  encoder_state1 = 24;
		  break;
	 case 15:
	 	  encoder_state1 = 12;
		  break;


	 case 16:
	 	  encoder_state1 = 16;
		  break;
	 case 17:
	 	  encoder_state1 = 20;
		  encoder_action1 = 2;
		  break;
	 case 18:
	 	  encoder_state1 = 8;
		  break;
	 case 19:
	 	  encoder_state1 = 16;
		  break;


	 case 20:
	 	  encoder_state1 = 0;
		  break;
	 case 21:
	 	  encoder_state1 = 20;
		  break;
	 case 22:
	 	  encoder_state1 = 20;
		  break;
	 case 23:
	 	  encoder_state1 = 28;
		  break;


	 case 24:
	 	  encoder_state1 = 16;
		  break;
	 case 25:
	 	  encoder_state1 = 24;
		  break;
	 case 26:
	 	  encoder_state1 = 24;
		  break;
	 case 27:
	 	  encoder_state1 = 12;
		  break;


	 case 28:
	 	  encoder_state1 = 28;
		  break;
	 case 29:
	 	  encoder_state1 = 4;
		  break;
	 case 30:
	 	  encoder_state1 = 24;
		  break;
	 default:
	 	  encoder_state1 = 28;
	}
}

signed char TEST_ENCODER1(signed char encoder_status)
{
	 if (encoder_status == 1){
(*(volatile unsigned char *)0x38) |= 0x01;


		}
	else if (encoder_status == 2){
(*(volatile unsigned char *)0x38) &= ~0x01;


		}
	encoder_status = 0;
	return encoder_status;
}





unsigned char READ_ENCODER2(void)
{
	 unsigned char i;



	 i =(*(volatile unsigned char *)0x21);

	 return i;
}

void TRANSLATE_ENCODER2(unsigned char encoder2)
{
	 if ((encoder2 & 0x10) == 0){
	  	if (release2 == 0 && switch2 == 0){
		   switch2 = 1;


#line 1336 "H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c"
		   if (mute == 0){
		   	 mute = 1;
			 OPTREX_lcd_display(line4, mute_temp);
			 screen = 1;
			 volume_check = 1;
			 mute_level = volume;
			 level = 0;
			 }
			else{
		   	 OPTREX_lcd_display(line4, line5);
			 mute = 0;
			 screen = 1;
			 volume_check = 1;
			 level = mute_level;
			 }
		}
	}
	else{

		if (switch2 == 1)
		   release2 = 1;
	}
}

void DEBOUNCE_ENCODER2(void)
{
 if (release2 == 1){
 	if (switch2_counter < 255)
	   ++switch2_counter;
	else{
		switch2_counter = 0;
		release2 = 0;
		switch2 = 0;
		}
	}
}

void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
{
	 switch (encoder2 & 0x0C){
	 case 0:
	 	shaft_encoder2 = 0;
		break;
	 case 4:
	 	shaft_encoder2 = 1;
		break;
	 case 8:
	 	shaft_encoder2 = 2;
		break;
	 default:
	 	shaft_encoder2 = 3;
		}
}












void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft)
{
	if ((counter >= 20) && (LARGE_change == 1)){

	 FINE_change = 2;
	 LARGE_change = 0;
	 encoder_state2_fine = encoder_state2_large;
	 }

	else if ((counter >= 20) && (FINE_change != 0)){
	 switch (encoder_state2_fine+shaft){
	 case 0:
	 	  encoder_state2_fine = 0;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 1:
	 	  encoder_state2_fine = 20;
		  break;
	 case 2:
	 	  encoder_state2_fine = 8;
		  encoder_action2 = 1;

		  FINE_change = 1;
		  ++FINE_counter;
		  if (FINE_counter > 10)
		  	 counter = 0;
		  break;
	 case 3:
	 	  encoder_state2_fine = 0;
		  break;


	 case 4:
	 	  encoder_state2_fine = 0;

		  break;
	 case 5:
	 	  encoder_state2_fine = 4;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 6:
	 	  encoder_state2_fine = 4;
		  break;
	 case 7:
	 	  encoder_state2_fine = 28;
		  break;


	 case 8:
	 	  encoder_state2_fine = 16;
		  break;
	 case 9:
	 	  encoder_state2_fine = 8;
		  break;
	 case 10:
	 	  encoder_state2_fine = 8;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 11:
	 	  encoder_state2_fine = 12;

		  break;


	 case 12:
	 	  encoder_state2_fine = 12;
		  break;
	 case 13:
	 	  encoder_state2_fine = 4;

		  break;
	 case 14:
	 	  encoder_state2_fine = 24;
		  break;
	 case 15:
	 	  encoder_state2_fine = 12;
		  if (counter < 254)
		   	 ++counter;
		  break;


	 case 16:
	 	  encoder_state2_fine = 16;
		  break;
	 case 17:
	 	  encoder_state2_fine = 20;
		  encoder_action2 = 2;

		  FINE_change = 2;
		  ++FINE_counter;
		  if (FINE_counter > 10)
		  	 counter = 0;
		  break;
	 case 18:
	 	  encoder_state2_fine = 8;
		  break;
	 case 19:
	 	  encoder_state2_fine = 16;
		  break;


	 case 20:
	 	  encoder_state2_fine = 0;
		  break;
	 case 21:
	 	  encoder_state2_fine = 20;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 22:
	 	  encoder_state2_fine = 20;
		  break;
	 case 23:
	 	  encoder_state2_fine = 28;

		  break;


	 case 24:
	 	  encoder_state2_fine = 16;

		  break;
	 case 25:
	 	  encoder_state2_fine = 24;
		  break;
	 case 26:
	 	  encoder_state2_fine = 24;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 27:
	 	  encoder_state2_fine = 12;
		  break;


	 case 28:
	 	  encoder_state2_fine = 28;
		  break;
	 case 29:
	 	  encoder_state2_fine = 4;
		  break;
	 case 30:
	 	  encoder_state2_fine = 24;

		  break;
	 default:
	 	  encoder_state2_fine = 28;
		  if (counter < 254)
		   	 ++counter;
		  }
	}
}







void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft)
{
	 if ((counter < 20) && (FINE_change != 0) && (FINE_counter > 10)){

	   LARGE_change = 1;
	   if (FINE_change == 2){
	      encoder_state2_large = 0;
		  FINE_change = 0;
		  FINE_counter = 0;
	 	  shaft = 0;
		  }
	   else{
	   	  encoder_state2_large = 16;
		  FINE_change = 0;
		  FINE_counter = 0;
		  shaft = 0;
		  }
	}
	if ((counter < 20) && (LARGE_change == 1)){



	 switch (encoder_state2_large+shaft){
	 case 0:
	 	  encoder_state2_large = 0;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 1:
	 	  encoder_state2_large = 20;
		  break;
	 case 2:
	 	  encoder_state2_large = 8;
		  encoder_action2 = 1;
		  counter = 0;
		  break;
	 case 3:
	 	  encoder_state2_large = 0;
		  if (counter < 254)
		   	 ++counter;
		  break;


	 case 4:
	 	  encoder_state2_large = 0;
		  encoder_action2 = 1;
		  counter = 0;
		  break;
	 case 5:
	 	  encoder_state2_large = 4;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 6:
	 	  encoder_state2_large = 4;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 7:
	 	  encoder_state2_large = 28;
		  break;


	 case 8:
	 	  encoder_state2_large = 16;
		  break;
	 case 9:
	 	  encoder_state2_large = 8;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 10:
	 	  encoder_state2_large = 8;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 11:
	 	  encoder_state2_large = 12;
		  encoder_action2 = 1;
		  counter = 0;
		  break;


	 case 12:
	 	  encoder_state2_large = 12;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 13:
	 	  encoder_state2_large = 4;
		  encoder_action2 = 1;
		  counter = 0;
		  break;
	 case 14:
	 	  encoder_state2_large = 24;
		  break;
	 case 15:
	 	  encoder_state2_large = 12;
		  if (counter < 254)
		   	 ++counter;
		  break;


	 case 16:
	 	  encoder_state2_large = 16;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 17:
	 	  encoder_state2_large = 20;
		  encoder_action2 = 2;
		  counter = 0;
		  break;
	 case 18:
	 	  encoder_state2_large = 8;
		  break;
	 case 19:
	 	  encoder_state2_large = 16;
		  if (counter < 254)
		   	 ++counter;
		  break;


	 case 20:
	 	  encoder_state2_large = 0;
		  break;
	 case 21:
	 	  encoder_state2_large = 20;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 22:
	 	  encoder_state2_large = 20;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 23:
	 	  encoder_state2_large = 28;
		  encoder_action2 = 2;
		  counter = 0;
		  break;


	 case 24:
	 	  encoder_state2_large = 16;
		  encoder_action2 = 2;
		  counter = 0;
		  break;
	 case 25:
	 	  encoder_state2_large = 24;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 26:
	 	  encoder_state2_large = 24;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 27:
	 	  encoder_state2_large = 12;
		  break;


	 case 28:
	 	  encoder_state2_large = 28;
		  if (counter < 254)
		   	 ++counter;
		  break;
	 case 29:
	 	  encoder_state2_large = 4;
		  break;
	 case 30:
	 	  encoder_state2_large = 24;
		  encoder_action2 = 2;
		  counter = 0;
		  break;
	 default:
	 	  encoder_state2_large = 28;
		  if (counter < 254)
		   	 ++counter;
		  }
	}
}

signed char TEST_ENCODER2(signed char encoder_status)
{
	 if (encoder_status == 1){
(*(volatile unsigned char *)0x38) |= 0x02;


		}
	 else if (encoder_status == 2){
(*(volatile unsigned char *)0x38) &= ~0x02;


		}
	encoder_status = 0;
	return encoder_status;
}





unsigned char audio_update(unsigned char audio_status)
{
 if (encoder_action1 != 0){
 	display = 1;
 	if (encoder_action1 == 1){
	   if (audio_status == 3)
	   	  audio_status = 0;
	   else
	   	  ++audio_status;
		  }
	else if (encoder_action1 == 2){
		if (audio_status == 0)
		   audio_status = 3;
		else
		  --audio_status;
		  }
	 }
 encoder_action1 = 0;
 return audio_status;
}

unsigned char volume_update(unsigned char volume_level)
{
 if (encoder_action2 != 0){
 	display = 2;
	volume_check = 1;
 	if (encoder_action2 == 1){
	   if (volume_level == 255)
	   	  volume_level = 255;
	   else
	   	  volume_level++;
		  }
	else if (encoder_action2 == 2){
		if (volume_level == 0)
		   volume_level = 0;
		else
		  volume_level--;
		  }
 }
 encoder_action2 = 0;
 return volume_level;
}

void update_display(unsigned char audio_status, unsigned char volume_level)
{
 if (display != 0){
 	if (display == 1){
	   switch(audio_status){
	   	case 0:
		 	  *(line2 + 8) = 0x31;
			  break;
		case 1:
			  *(line2 + 8) = 0x32;
			  break;
		case 2:
			  *(line2 + 8) = 0x33;
			  break;
		default:
			  *(line2 + 8) = 0x34;
			  }
		}
	if (display == 2){
		level = volume_level;

		*(line5 + 0) = 0x20;
		*(line5 + 0 + 1) = 0x20;
		*(line5 + 0 + 2) = 0x20;
		*(line5 + 0 + 3) = 0x20;
		*(line5 + 0 + 4) = 0x20;
		*(line5 + 0 + 5) = 0x20;
		*(line5 + 0 + 6) = 0x20;
		*(line5 + 0 + 7) = 0x20;
		*(line5 + 0 + 8) = 0x20;
		*(line5 + 0 + 9) = 0x20;
		*(line5 + 0 + 10) = 0x20;
		*(line5 + 0 + 11) = 0x20;
		*(line5 + 0 + 12) = 0x20;
		*(line5 + 0 + 13) = 0x20;
		*(line5 + 0 + 14) = 0x20;
		*(line5 + 0 + 15) = 0x20;

		if (volume_level == 0){
		 	  *(line5 + 0 + 6) = 0x4D;
		   	  *(line5 + 0 + 7) = 0x75;
		   	  *(line5 + 0 + 8) = 0x74;
		   	  *(line5 + 0 + 9) = 0x65;
			  level = 0;
			  }
		else if (volume_level <= 31 && volume_level > 15){
		 	  *(line5 + 0) = 0xFF;
			  }
		else if (volume_level <= 46 && volume_level > 31){
		 	  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  }
		else if (volume_level <= 61 && volume_level > 46){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  }
		else if (volume_level <= 76 && volume_level > 61){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  }
		else if (volume_level <= 91 && volume_level > 76){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  }
		else if (volume_level <= 106 && volume_level > 91){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  }
		else if (volume_level <= 121 && volume_level > 106){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  }
		else if (volume_level <= 136 && volume_level > 121){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  }
		else if (volume_level <= 151 && volume_level > 136){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  *(line5 + 0 + 8) = 0xFF;
			  }
	    else if (volume_level <= 166 && volume_level > 151){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  *(line5 + 0 + 8) = 0xFF;
			  *(line5 + 0 + 9) = 0xFF;
			  }
		else if (volume_level <= 181 && volume_level > 166){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  *(line5 + 0 + 8) = 0xFF;
			  *(line5 + 0 + 9) = 0xFF;
			  *(line5 + 0 + 10) = 0xFF;
			  }
		else if (volume_level <= 196 && volume_level > 181){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  *(line5 + 0 + 8) = 0xFF;
			  *(line5 + 0 + 9) = 0xFF;
			  *(line5 + 0 + 10) = 0xFF;
			  *(line5 + 0 + 11) = 0xFF;
			  }
		else if (volume_level <= 211 && volume_level > 196){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  *(line5 + 0 + 8) = 0xFF;
			  *(line5 + 0 + 9) = 0xFF;
			  *(line5 + 0 + 10) = 0xFF;
			  *(line5 + 0 + 11) = 0xFF;
			  *(line5 + 0 + 12) = 0xFF;
			  }
		else if (volume_level <= 226 && volume_level > 211){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  *(line5 + 0 + 8) = 0xFF;
			  *(line5 + 0 + 9) = 0xFF;
			  *(line5 + 0 + 10) = 0xFF;
			  *(line5 + 0 + 11) = 0xFF;
			  *(line5 + 0 + 12) = 0xFF;
			  *(line5 + 0 + 13) = 0xFF;
			  }
		else if (volume_level <= 241 && volume_level > 226){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  *(line5 + 0 + 8) = 0xFF;
			  *(line5 + 0 + 9) = 0xFF;
			  *(line5 + 0 + 10) = 0xFF;
			  *(line5 + 0 + 11) = 0xFF;
			  *(line5 + 0 + 12) = 0xFF;
			  *(line5 + 0 + 13) = 0xFF;
			  *(line5 + 0 + 14) = 0xFF;
			  }
		else if (volume_level <= 255 && volume_level > 241){
			  *(line5 + 0) = 0xFF;
			  *(line5 + 0 + 1) = 0xFF;
			  *(line5 + 0 + 2) = 0xFF;
			  *(line5 + 0 + 3) = 0xFF;
			  *(line5 + 0 + 4) = 0xFF;
			  *(line5 + 0 + 5) = 0xFF;
			  *(line5 + 0 + 6) = 0xFF;
			  *(line5 + 0 + 7) = 0xFF;
			  *(line5 + 0 + 8) = 0xFF;
			  *(line5 + 0 + 9) = 0xFF;
			  *(line5 + 0 + 10) = 0xFF;
			  *(line5 + 0 + 11) = 0xFF;
			  *(line5 + 0 + 12) = 0xFF;
			  *(line5 + 0 + 13) = 0xFF;
			  *(line5 + 0 + 14) = 0xFF;
			  *(line5 + 0 + 15) = 0xFF;
			  }
		}
	if (display == 1){
	   OPTREX_lcd_display(line3,line2);
	   display = 0;
	   screen = 0;
	   }
	else if (display == 2){
	   OPTREX_lcd_display(line4, line5);
	   display = 0;
	   screen = 1;
	   }
	}
}

void activity_monitor(void)
{

 if (volume_check != 0){
  	activity_counter = 0;
	volume_check = 0;
	}
 else if (screen == 1){
 	if (activity_counter == 16000){
	  	 screen = 0;
		 display = 1;
		 }
	else
	  activity_counter++;
	  }
}


void duty_cycle(void)
{
 if (backlight == 0){
 	if (backlight_counter != 5){
(*(volatile unsigned char *)0x38) &= ~0x10;
	   backlight = 0;
	   ++backlight_counter;
	   }
	 else{
(*(volatile unsigned char *)0x38) |= 0x10;
	   backlight = 1;
	   backlight_counter = 0;
	   }
	}
 else {
 	if (backlight_counter != 5){
(*(volatile unsigned char *)0x38) |= 0x10;
	   backlight = 1;
	   ++backlight_counter;
	   }
	 else{
(*(volatile unsigned char *)0x38) &= ~0x10;
	   backlight = 0;
	   backlight_counter = 0;
	   }
	}
}






void main()
{
	 initialization();
	 OPTREX_lcd_display(op_line1, op_line2);

	 wait_ms(500);
	 wait_ms(500);

	 OPTREX_lcd_display(line3,line2);

	 while(1)
	 		{

 asm("wdr");



			duty_cycle();
			encoder1_data = READ_ENCODER1();
			encoder2_data = READ_ENCODER2();
			TRANSLATE_ENCODER1(encoder1_data);
			DEBOUNCE_ENCODER1();
			TRANSLATE_ENCODER2(encoder2_data);
			DEBOUNCE_ENCODER2();
			TRANSLATE_SHAFT_ENCODER1(encoder1_data);
			TRANSLATE_SHAFT_ENCODER2(encoder2_data);
			PROCESS_SHAFT_ENCODER1(shaft_encoder1);
			PROCESS_SHAFT_ENCODER2_LARGE(shaft_encoder2);
			PROCESS_SHAFT_ENCODER2_FINE(shaft_encoder2);

 asm("wdr");

			audio = audio_update(audio);
			volume = volume_update(volume);
			activity_monitor();
			update_display(audio, volume);



			UART0_com_check();
			UART0_setup(audio, volume);
			UART0_transmit_counter();
			uart_data0 = UART0_receive();
			uart_valid0 = UART0_translate();





			UART1_transmit_counter();


			}
}
