#line 1 "H:\ams4e\Software\SD403\working\SD403.c"









#line 1 "C:/icc/include/iom128v.h"




#line 7 "C:/icc/include/iom128v.h"


#line 11 "C:/icc/include/iom128v.h"


#line 14 "C:/icc/include/iom128v.h"


#line 17 "C:/icc/include/iom128v.h"


#line 20 "C:/icc/include/iom128v.h"






























































































































































































































































































































































































































































































































































































































































































































































































#line 11 "H:\ams4e\Software\SD403\working\SD403.c"
#line 1 "C:/icc/include/macros.h"






























#line 33 "C:/icc/include/macros.h"











void _StackCheck(void);
void _StackOverflowed(char);




#line 12 "H:\ams4e\Software\SD403\working\SD403.c"




























































unsigned int switch1, switch2;
unsigned char encoder1_data, encoder2_data;
unsigned char shaft_encoder1, shaft_encoder2;
signed char encoder_action1, encoder_action2;
unsigned char encoder_state1 = 0, encoder_state2 = 0;
unsigned char BusyFlag;

unsigned int com_counter0, transmit_counter0;
unsigned char uart_data0, uart_tx_data0, uart_received0 = 0, no_com, uart_valid0 =1;
unsigned char buffer_free0 = 1, uart_byte1 = 0;
unsigned char uart_data1, buffer_free1 = 0, uart_received1 = 0, uart_valid1;
unsigned char uart_tx_data1, uart_byte2 = 0;
unsigned int com_counter1, transmit_counter1;
unsigned char RX_MODE = 0; TX_MODE = 1;

unsigned char audio=0, volume=30, display;
int level = 76;
unsigned char backlight=0, backlight_counter;
unsigned char swap = 0, address = 0, old_data = 0;
unsigned char uart_byte_received0 = 0, response = 0;

unsigned char analog=0, digital=1, embedded=0, release1, switch1_counter;
unsigned char mute=0, release2, switch2_counter, screen=0;

unsigned char dolbydigital, dolbye, dolbydigital_display, dolbye_display, PCM=1, NO_LOCK=1;

char *line1 = "WARDBECK SYSTEMS";
char *line2 = "SD403 COMM V1.00";
char *av_line1 = "   SD403 ADD1   ";
char *av_line2 = " CD GR1 1 2 3 4 ";
char *temp 	   = "    ";
char *line3 = "   SD403 ADD1   ";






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
void UART0_setup(unsigned char swap_data);
void UART0_trasmit_counter(void);
void UART1_com_check(void);
void UART1_setup(unsigned char volume_level);
void UART1_trasmit_counter(void);
void UART0_TX_RX_CONTROL(void);



unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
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

(*(volatile unsigned char *)0x62) |= 0x04;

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

unsigned char UART0_translate(void)
{
 int i;
 unsigned char uartvalid = 0;

 if (RX_MODE == 1){
 	if (response == 0){
 	   if ((uart_received0 == 1) && (uart_data0 == 0xC2) && (uart_byte_received0 == 0)){
 	   	  uart_byte_received0 = 1;
	   	  uartvalid = 1;
	   	  uart_received0 = 0;
       	  com_counter0 = 0;
	   	  }
 	   else if ((uart_received0 == 1) && (uart_data0 == address) && (uart_byte_received0 == 1)){
 	   	  uart_byte_received0 = 2;
	   	  uartvalid = 1;
	   	  uart_received0 = 0;
       	  com_counter0 = 0;
	   	  no_com = 0;
	   	  }
	   else if ((uart_received0 == 1) && (uart_data0 != address) && (uart_byte_received0 == 1)){
 	   	  uart_byte_received0 = 0;
	   	  uartvalid = 0;
	   	  uart_received0 = 0;
       	  com_counter0 = 0;

	   	  *(line2 + 1) = 0x20;
	   	  *(line2 + 1 + 1) = 0x20;
	   	  *(line2 + 6) = 0x20;
	   	  *(line2 + 6 - 1) = 0x20;
	   	  *(line2 + 6 - 2) = 0x20;
	   	  *(line2 + 8) = 0x20;
	   	  *(line2 + 10) = 0x20;
	   	  *(line2 + 12) = 0x20;
	   	  *(line2 + 14) = 0x20;
	   	  *(line2 + 6) = 0x20;
	   	  *(line2 + 6 + 1) = 0x20;
	   	  *(line2 + 6 + 2) = 0x20;
	   	  *(line2 + 6 + 3) = 0x20;
	   	  *(line2 + 6 + 4) = 0x20;

	   	  OPTREX_lcd_display(line3,line2);
	   	  old_data = 0x80;
	   	  }

	   else if ((uart_received0 == 1) && ((uart_data0 & 0x80) != 1) && (uart_byte_received0 == 2)){
	   	  uart_byte_received0 = 0;
	   	  uartvalid = 1;
	   	  uart_received0 = 0;
       	  com_counter0 = 0;

	   	  RX_MODE = 2;
	   	  TX_MODE = 1;

	   	  *(line2 + 7) = 0x20;
	   	  *(line2 + 7 + 1) = 0x20;
	   	  *(line2 + 6) = 0x20;
	   	  *(line2 + 6 + 1) = 0x20;
	   	  *(line2 + 6 + 2) = 0x20;
	   	  *(line2 + 6 + 3) = 0x20;
	   	  *(line2 + 6 + 4) = 0x20;

	   	  if (old_data != uart_data0){
	   	  	 if ((uart_data0 & 0x40) != 0){
	   	  	 	*(line2 + 1) = 0x43;
	   	  	 	*(line2 + 1 + 1) = 0x44;

		     	switch(uart_data0 & 0x30){
	   	  	 		case 0x30:
	   	  			 *(line2 + 6) = 0x34;
		  			 *(line2 + 6 - 1) = 0x52;
		  			 *(line2 + 6 - 2) = 0x47;
		  			 break;
	   	  			case 0x20:
	   	  			 *(line2 + 6) = 0x33;
		  			 *(line2 + 6 - 1) = 0x52;
		  			 *(line2 + 6 - 2) = 0x47;
		  			 break;
	   	  			case 0x10:
	   	  			 *(line2 + 6) = 0x32;
		  			 *(line2 + 6 - 1) = 0x52;
		  			 *(line2 + 6 - 2) = 0x47;
		  			 break;
	   	  			default:
	   	  			 *(line2 + 6) = 0x31;
		  			 *(line2 + 6 - 1) = 0x52;
		  			 *(line2 + 6 - 2) = 0x47;
		  			 }

	   	  		switch(uart_data0 & 0x0F){
	   	  			case 1:
		  			 *(line2 + 8) = 0x31;
		  			 *(line2 + 10) = 0x20;
		  			 *(line2 + 12) = 0x20;
		  			 *(line2 + 14) = 0x20;
		  			 break;
	      			case 2:
		  			 *(line2 + 8) = 0x20;
		  			 *(line2 + 10) = 0x32;
		  			 *(line2 + 12) = 0x20;
		  			 *(line2 + 14) = 0x20;
		  			 break;
		  			case 3:
		  			 *(line2 + 8) = 0x31;
		  			 *(line2 + 10) = 0x32;
		  			 *(line2 + 12) = 0x20;
		  			 *(line2 + 14) = 0x20;
		  			 break;
		  			case 4:
		  			 *(line2 + 8) = 0x20;
		  			 *(line2 + 10) = 0x20;
		  			 *(line2 + 12) = 0x33;
		  			 *(line2 + 14) = 0x20;
		  			 break;
		  			case 5:
		  			 *(line2 + 8) = 0x31;
		  			 *(line2 + 10) = 0x20;
		  			 *(line2 + 12) = 0x33;
		  			 *(line2 + 14) = 0x20;
		  			 break;
		  			case 6:
		  			 *(line2 + 8) = 0x20;
		  			 *(line2 + 10) = 0x32;
		  			 *(line2 + 12) = 0x33;
		  			 *(line2 + 14) = 0x20;
		  			 break;
		  			case 7:
		  			 *(line2 + 8) = 0x31;
		  			 *(line2 + 10) = 0x32;
		  			 *(line2 + 12) = 0x33;
		  			 *(line2 + 14) = 0x20;
		  			 break;
		  			case 8:
		  			 *(line2 + 8) = 0x20;
		  			 *(line2 + 10) = 0x20;
		  			 *(line2 + 12) = 0x20;
		  			 *(line2 + 14) = 0x34;
		 			 break;
		  			case 9:
		  			 *(line2 + 8) = 0x31;
		  			 *(line2 + 10) = 0x20;
		  			 *(line2 + 12) = 0x20;
		  			 *(line2 + 14) = 0x34;
		  			 break;
		  			case 10:
		  			 *(line2 + 8) = 0x20;
		  			 *(line2 + 10) = 0x32;
		  			 *(line2 + 12) = 0x20;
		  			 *(line2 + 14) = 0x34;
		  			 break;
		  			case 11:
		  			 *(line2 + 8) = 0x31;
		  			 *(line2 + 10) = 0x32;
		  			 *(line2 + 12) = 0x20;
		  			 *(line2 + 14) = 0x34;
		  			 break;
		  			case 12:
		  			 *(line2 + 8) = 0x20;
		  			 *(line2 + 10) = 0x20;
		  			 *(line2 + 12) = 0x33;
		  			 *(line2 + 14) = 0x34;
		  			 break;
		  			case 13:
		  			 *(line2 + 8) = 0x31;
		  			 *(line2 + 10) = 0x20;
		  			 *(line2 + 12) = 0x33;
		  			 *(line2 + 14) = 0x34;
		 			 break;
		  			case 14:
		  			 *(line2 + 8) = 0x20;
		  			 *(line2 + 10) = 0x32;
		  			 *(line2 + 12) = 0x33;
		  			 *(line2 + 14) = 0x34;
		  			 break;
		  			case 15:
		  			 *(line2 + 8) = 0x31;
		  			 *(line2 + 10) = 0x32;
		  			 *(line2 + 12) = 0x33;
		  			 *(line2 + 14) = 0x34;
		  			 break;
		  			default:
		  			 *(line2 + 8) = 0x20;
		  			 *(line2 + 10) = 0x20;
		  			 *(line2 + 12) = 0x20;
		  			 *(line2 + 14) = 0x20;
		  			 }
		  		 }
			  else{
	   	  		*(line2 + 1) = 0x20;
	   	  		*(line2 + 1 + 1) = 0x20;

		  		*(line2 + 8) = 0x20;
		  		*(line2 + 10) = 0x20;
		  		*(line2 + 12) = 0x20;
		  		*(line2 + 14) = 0x20;

		  		*(line2 + 6) = 0x20;
		  		*(line2 + 6 - 1) = 0x20;
		  		*(line2 + 6 - 2) = 0x20;

		  		*(line2 + 6) = 0x45;
		  		*(line2 + 6 + 1) = 0x52;
		  		*(line2 + 6 + 2) = 0x52;
		  		*(line2 + 6 + 3) = 0x4F;
		  		*(line2 + 6 + 4) = 0x52;
		  		}

		  	old_data = uart_data0;
		  	OPTREX_lcd_display(line3,line2);
			}
		}
	 }
	 else
	 	 uartvalid = 1;
 }
 return uartvalid;
}

void UART0_com_check(void)
{
 if (RX_MODE == 1){
 	if (uart_valid0 == 0){
 	   if (com_counter0 != 1000)
	   	  ++com_counter0;
	   else{
	   	  com_counter0 = 0;



	   	  TX_MODE = 1;
	   	  RX_MODE = 2;

	   	  buffer_free0 = 1;
	   	  uart_valid0 = 1;
	   	  uart_byte1 = 0;
	   	  UART0_TX_RX_CONTROL();
	   	  UART0_setup(swap);
	   	  uart_valid0 = 0;
	   	  if (no_com == 0){
	   	  	 no_com = 1;

		  	 *(line2 + 1) = 0x20;
		  	 *(line2 + 1 + 1) = 0x20;
		  	 *(line2 + 6) = 0x20;
	  	  	 *(line2 + 6 - 1) = 0x20;
	   	  	 *(line2 + 6 - 2) = 0x20;
	  	  	 *(line2 + 8) = 0x20;
		  	 *(line2 + 10) = 0x20;
		  	 *(line2 + 12) = 0x20;
		  	 *(line2 + 14) = 0x20;

	      	 *(line2 + 7) = 0x4E;
		  	 *(line2 + 7 + 1) = 0x43;

		  	 OPTREX_lcd_display(line3,line2);
		     }
	 	  }
	   }
	}
}

void UART0_transmit_counter(void)
{
 if (TX_MODE == 1){
 	if (buffer_free0 == 0){
 	   if (transmit_counter0 != 250)
	   	  ++transmit_counter0;
	   else{
	   		transmit_counter0 = 0;
	   		uart_received0 = 0;
	   		UART0_transmit(uart_tx_data0);

	   		buffer_free0 = 1;
	   		uart_valid0 = 1;

	   }
	}
 }
}

void UART0_setup(unsigned char swap_data)
{
 if (TX_MODE == 1){
 	if (uart_byte1 == 0 && buffer_free0 == 1){
 	   uart_tx_data0 = 0;
	   uart_tx_data0 = uart_tx_data0 | 0xFF;
	   buffer_free0 = 0;
	   uart_byte1 = 1;

	   }
 	else if (uart_byte1 == 1 && buffer_free0 == 1){
 	   uart_tx_data0 = 0;
	   uart_tx_data0 = uart_tx_data1 | address;
	   buffer_free0 = 0;
	   uart_byte1 = 2;
	   }
 	else if (uart_byte1 == 2 && buffer_free0 == 1){
 	   uart_tx_data0 = 0;
	   uart_tx_data0 = uart_tx_data0 | 8;
	   buffer_free0 = 0;
	   uart_byte1 = 3;
	   }
 	else if (uart_byte1 == 3 && buffer_free0 == 1){
 	   uart_tx_data0 = 0;
	   uart_tx_data0 = uart_tx_data0 | 0;
	   buffer_free0 = 0;
	   uart_byte1 = 4;
	   response = uart_tx_data0;
	   }
 	else if (uart_byte1 == 4 && buffer_free0 == 1){
 	   uart_tx_data0 = 0;
	   uart_tx_data0 = uart_tx_data0 | swap_data;
	   buffer_free0 = 0;
	   uart_byte1 = 5;
	   }
	else if (uart_byte1 == 5 && buffer_free0 == 1){
 	   uart_tx_data0 = 0;
	   uart_tx_data0 = uart_tx_data0 | 0xAA;
	   buffer_free0 = 0;
	   uart_byte1 = 0;
	   RX_MODE = 1;
	   TX_MODE = 2;
	   }
 	 }
}


void UART0_TX_RX_CONTROL(void)
{

 if ((RX_MODE == 1) && (TX_MODE == 2) && (buffer_free0 == 1)){

(*(volatile unsigned char *)0x62) &= ~0x04;
	TX_MODE = 0;
	RX_MODE = 1;
	}


  else if ((TX_MODE == 1) && (RX_MODE == 2) && (uart_valid0 == 1)){

(*(volatile unsigned char *)0x62) |= 0x04;
	RX_MODE = 0;
	TX_MODE = 1;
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
 	if (com_counter1 != 1000)
	   ++com_counter1;
	else{
	   com_counter1 = 0;






#line 963 "H:\ams4e\Software\SD403\working\SD403.c"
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


void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
{


	 switch (encoder_state2+shaft){
	 case 0:
	 	  encoder_state2 = 0;
		  break;
	 case 1:
	 	  encoder_state2 = 20;
		  break;
	 case 2:
	 	  encoder_state2 = 8;
		  encoder_action2 = 1;
		  break;
	 case 3:
	 	  encoder_state2 = 0;
		  break;


	 case 4:
	 	  encoder_state2 = 0;
		  break;
	 case 5:
	 	  encoder_state2 = 4;
		  break;
	 case 6:
	 	  encoder_state2 = 4;
		  break;
	 case 7:
	 	  encoder_state2 = 28;
		  break;


	 case 8:
	 	  encoder_state2 = 16;
		  break;
	 case 9:
	 	  encoder_state2 = 8;
		  break;
	 case 10:
	 	  encoder_state2 = 8;
		  break;
	 case 11:
	 	  encoder_state2 = 12;
		  break;


	 case 12:
	 	  encoder_state2 = 12;
		  break;
	 case 13:
	 	  encoder_state2 = 4;
		  break;
	 case 14:
	 	  encoder_state2 = 24;
		  break;
	 case 15:
	 	  encoder_state2 = 12;
		  break;


	 case 16:
	 	  encoder_state2 = 16;
		  break;
	 case 17:
	 	  encoder_state2 = 20;
		  encoder_action2 = 2;
		  break;
	 case 18:
	 	  encoder_state2 = 8;
		  break;
	 case 19:
	 	  encoder_state2 = 16;
		  break;


	 case 20:
	 	  encoder_state2 = 0;
		  break;
	 case 21:
	 	  encoder_state2 = 20;
		  break;
	 case 22:
	 	  encoder_state2 = 20;
		  break;
	 case 23:
	 	  encoder_state2 = 28;
		  break;


	 case 24:
	 	  encoder_state2 = 16;
		  break;
	 case 25:
	 	  encoder_state2 = 24;
		  break;
	 case 26:
	 	  encoder_state2 = 24;
		  break;
	 case 27:
	 	  encoder_state2 = 12;
		  break;


	 case 28:
	 	  encoder_state2 = 28;
		  break;
	 case 29:
	 	  encoder_state2 = 4;
		  break;
	 case 30:
	 	  encoder_state2 = 24;
		  break;
	 default:
	 	  encoder_state2 = 28;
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
 if (encoder_action2 != 0){
 	display = 2;
 	if (encoder_action2 == 1){
	   if (audio_status == 3)
	   	  audio_status = 0;
	   else
	   	  ++audio_status;
		  }
	else if (encoder_action2 == 2){
		if (audio_status == 0)
		   audio_status = 3;
		else
		  --audio_status;
		  }
	 }
 encoder_action2 = 0;
 return audio_status;
}

unsigned char Address_update(unsigned char current_address)
{
 if (encoder_action1 != 0){
 	display = 1;
 	if (encoder_action1 == 1){
	   if (current_address == 9)
	   	  current_address = 9;
	   else
	   	  current_address++;
		  }
	else if (encoder_action1 == 2){
		if (current_address == 0)
		  current_address = 0;
		else
		  current_address--;
		  }
 }
 encoder_action1 = 0;
 return current_address;
}

void update_display(unsigned char current_address, unsigned char volume_level)
{
 if (display != 0){
 	if (display == 1){

	   *(line3 + 12 + 1) = 0x20;

		switch(current_address){
	   	case 0:
		 	  *(line3 + 12) = 0x31;
			  break;
		case 1:
			  *(line3 + 12) = 0x32;
			  break;
		case 2:
			  *(line3 + 12) = 0x33;
			  break;
		case 3:
			  *(line3 + 12) = 0x34;
			  break;
		case 4:
			  *(line3 + 12) = 0x35;
			  break;
		case 5:
			  *(line3 + 12) = 0x36;
			  break;
		case 6:
			  *(line3 + 12) = 0x37;
			  break;
		case 7:
			  *(line3 + 12) = 0x38;
			  break;
		case 8:
			  *(line3 + 12) = 0x39;
			  break;
		default:
			  *(line3 + 12) = 0x31;
			  *(line3 + 12 + 1) = 0x30;
			  }
		}

	if (display == 3){
		*(line2 + 12) = 0x20;
		*(line2 + 12 + 1) = 0x20;
		*(line2 + 12 + 2) = 0x20;
		*(line2 + 12 - 1) = 0x20;
		switch(volume_level){
	   	case 0:
		 	  *(line2 + 12 - 1) = 0x4D;
		   	  *(line2 + 12) = 0x75;
		   	  *(line2 + 12 + 1) = 0x74;
		   	  *(line2 + 12 + 2) = 0x65;
			  level = 0;
			  break;
		case 1:
			  *(line2 + 12) = 0x31;
			  level = 0 +(2.55 *volume_level);
			  break;
		case 2:
			  *(line2 + 12) = 0x32;
			  level = 0 +(2.55 *volume_level);
			  break;
		case 3:
		 	  *(line2 + 12) = 0x33;
			  level = 0 +(2.55 *volume_level);
			  break;
		default:
			  *(line2 + 12) = 0x31;
			  *(line2 + 12 + 1) = 0x30;
			  *(line2 + 12 + 2) = 0x30;
			  level = 254;
			  }
		}
	OPTREX_lcd_display(line3,line2);
	display = 0;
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
	 OPTREX_lcd_display(line1,line2);

	 wait_ms(500);
	 wait_ms(500);

	 line1 = av_line1;
	 line2 = av_line2;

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
			PROCESS_SHAFT_ENCODER2(shaft_encoder2);

 asm("wdr");

			address = Address_update(address);

			update_display(address, volume);



			UART0_com_check();
			UART0_setup(swap);
			UART0_transmit_counter();
			uart_data0 = UART0_receive();
			uart_valid0 = UART0_translate();
			UART0_TX_RX_CONTROL();








			}
}
