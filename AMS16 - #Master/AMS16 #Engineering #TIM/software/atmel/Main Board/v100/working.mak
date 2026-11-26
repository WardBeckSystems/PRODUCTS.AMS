CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.07" -DATMEGA -DATMega128  -l -g -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100.o sharc.o altera.o eeprom.o uart0.o spi.o common.o gennum.o 

WORKING:	$(FILES)
	$(CC) -o WORKING $(LFLAGS) @WORKING.lk   -lstudio -lcatmega
v100.o: H:\AMS16\software\atmel\v100w\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\v100w\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\v100w\altera.h H:\AMS16\software\atmel\v100w\sharc.h H:\AMS16\software\atmel\v100w\spi.h H:\AMS16\software\atmel\v100w\uart0.h H:\AMS16\software\atmel\v100w\gennum.h
v100.o:	H:\AMS16\software\atmel\v100w\v100.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\v100w\v100.c
sharc.o: H:\AMS16\software\atmel\v100w\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\v100w\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\v100w\altera.h H:\AMS16\software\atmel\v100w\sharc.h H:\AMS16\software\atmel\v100w\spi.h H:\AMS16\software\atmel\v100w\uart0.h H:\AMS16\software\atmel\v100w\gennum.h
sharc.o:	H:\AMS16\software\atmel\v100w\sharc.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\v100w\sharc.c
altera.o: H:\AMS16\software\atmel\v100w\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\v100w\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\v100w\altera.h H:\AMS16\software\atmel\v100w\sharc.h H:\AMS16\software\atmel\v100w\spi.h H:\AMS16\software\atmel\v100w\uart0.h H:\AMS16\software\atmel\v100w\gennum.h
altera.o:	H:\AMS16\software\atmel\v100w\altera.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\v100w\altera.c
eeprom.o: H:\AMS16\software\atmel\v100w\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\v100w\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\v100w\altera.h H:\AMS16\software\atmel\v100w\sharc.h H:\AMS16\software\atmel\v100w\spi.h H:\AMS16\software\atmel\v100w\uart0.h H:\AMS16\software\atmel\v100w\gennum.h
eeprom.o:	H:\AMS16\software\atmel\v100w\eeprom.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\v100w\eeprom.c
uart0.o: H:\AMS16\software\atmel\v100w\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\v100w\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\v100w\altera.h H:\AMS16\software\atmel\v100w\sharc.h H:\AMS16\software\atmel\v100w\spi.h H:\AMS16\software\atmel\v100w\uart0.h H:\AMS16\software\atmel\v100w\gennum.h
uart0.o:	H:\AMS16\software\atmel\v100w\uart0.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\v100w\uart0.c
spi.o: H:\AMS16\software\atmel\v100w\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\v100w\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\v100w\altera.h H:\AMS16\software\atmel\v100w\sharc.h H:\AMS16\software\atmel\v100w\spi.h H:\AMS16\software\atmel\v100w\uart0.h H:\AMS16\software\atmel\v100w\gennum.h
spi.o:	H:\AMS16\software\atmel\v100w\spi.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\v100w\spi.c
common.o: H:\AMS16\software\atmel\v100w\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\v100w\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\v100w\altera.h H:\AMS16\software\atmel\v100w\sharc.h H:\AMS16\software\atmel\v100w\spi.h H:\AMS16\software\atmel\v100w\uart0.h H:\AMS16\software\atmel\v100w\gennum.h
common.o:	H:\AMS16\software\atmel\v100w\common.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\v100w\common.c
gennum.o: H:\AMS16\software\atmel\v100w\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\v100w\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\v100w\altera.h H:\AMS16\software\atmel\v100w\sharc.h H:\AMS16\software\atmel\v100w\spi.h H:\AMS16\software\atmel\v100w\uart0.h H:\AMS16\software\atmel\v100w\gennum.h
gennum.o:	H:\AMS16\software\atmel\v100w\gennum.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\v100w\gennum.c
