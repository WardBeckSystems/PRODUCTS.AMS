CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.07" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100.o common.o altera.o sharc.o uart0.o eeprom.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatmega
v100.o: C:\Ward-Beck\Products\AMS16\software\atmel\working\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ward-Beck\Products\AMS16\software\atmel\working\altera.h C:\Ward-Beck\Products\AMS16\software\atmel\working\sharc.h C:\Ward-Beck\Products\AMS16\software\atmel\working\uart0.h C:\Ward-Beck\Products\AMS16\software\atmel\working\eeprom.h
v100.o:	C:\Ward-Beck\Products\AMS16\software\atmel\working\v100.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\AMS16\software\atmel\working\v100.c
common.o: C:\Ward-Beck\Products\AMS16\software\atmel\working\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ward-Beck\Products\AMS16\software\atmel\working\altera.h C:\Ward-Beck\Products\AMS16\software\atmel\working\sharc.h C:\Ward-Beck\Products\AMS16\software\atmel\working\uart0.h C:\Ward-Beck\Products\AMS16\software\atmel\working\eeprom.h
common.o:	C:\Ward-Beck\Products\AMS16\software\atmel\working\common.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\AMS16\software\atmel\working\common.c
altera.o: C:\Ward-Beck\Products\AMS16\software\atmel\working\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ward-Beck\Products\AMS16\software\atmel\working\altera.h C:\Ward-Beck\Products\AMS16\software\atmel\working\sharc.h C:\Ward-Beck\Products\AMS16\software\atmel\working\uart0.h C:\Ward-Beck\Products\AMS16\software\atmel\working\eeprom.h
altera.o:	C:\Ward-Beck\Products\AMS16\software\atmel\working\altera.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\AMS16\software\atmel\working\altera.c
sharc.o: C:\Ward-Beck\Products\AMS16\software\atmel\working\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ward-Beck\Products\AMS16\software\atmel\working\altera.h C:\Ward-Beck\Products\AMS16\software\atmel\working\sharc.h C:\Ward-Beck\Products\AMS16\software\atmel\working\uart0.h C:\Ward-Beck\Products\AMS16\software\atmel\working\eeprom.h
sharc.o:	C:\Ward-Beck\Products\AMS16\software\atmel\working\sharc.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\AMS16\software\atmel\working\sharc.c
uart0.o: C:\Ward-Beck\Products\AMS16\software\atmel\working\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ward-Beck\Products\AMS16\software\atmel\working\altera.h C:\Ward-Beck\Products\AMS16\software\atmel\working\sharc.h C:\Ward-Beck\Products\AMS16\software\atmel\working\uart0.h C:\Ward-Beck\Products\AMS16\software\atmel\working\eeprom.h
uart0.o:	C:\Ward-Beck\Products\AMS16\software\atmel\working\uart0.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\AMS16\software\atmel\working\uart0.c
eeprom.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
eeprom.o:	C:\Ward-Beck\Products\AMS16\software\atmel\working\eeprom.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\AMS16\software\atmel\working\eeprom.c
