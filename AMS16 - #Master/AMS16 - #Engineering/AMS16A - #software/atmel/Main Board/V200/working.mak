CC = iccavr
CFLAGS =  -IC:\iccv7avr715\include -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\iccv7avr715\lib -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100.o sharc.o altera.o eeprom.o uart0.o spi.o common.o gennum.o dolby.o 

WORKING:	$(FILES)
	$(CC) -o WORKING $(LFLAGS) @WORKING.lk   -lstudio -lcatm128
v100.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
v100.o:	H:\AMS16\software\atmel\MAINBO~1\V200\v100.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\v100.c
sharc.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
sharc.o:	H:\AMS16\software\atmel\MAINBO~1\V200\sharc.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\sharc.c
altera.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
altera.o:	H:\AMS16\software\atmel\MAINBO~1\V200\altera.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\altera.c
eeprom.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
eeprom.o:	H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.c
uart0.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
uart0.o:	H:\AMS16\software\atmel\MAINBO~1\V200\uart0.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\uart0.c
spi.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
spi.o:	H:\AMS16\software\atmel\MAINBO~1\V200\spi.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\spi.c
common.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
common.o:	H:\AMS16\software\atmel\MAINBO~1\V200\common.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\common.c
gennum.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
gennum.o:	H:\AMS16\software\atmel\MAINBO~1\V200\gennum.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\gennum.c
dolby.o: H:\AMS16\software\atmel\MAINBO~1\V200\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS16\software\atmel\MAINBO~1\V200\eeprom.h C:\iccv7avr\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\V200\altera.h H:\AMS16\software\atmel\MAINBO~1\V200\sharc.h H:\AMS16\software\atmel\MAINBO~1\V200\spi.h H:\AMS16\software\atmel\MAINBO~1\V200\uart0.h H:\AMS16\software\atmel\MAINBO~1\V200\gennum.h H:\AMS16\software\atmel\MAINBO~1\V200\dolby.h
dolby.o:	H:\AMS16\software\atmel\MAINBO~1\V200\dolby.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\V200\dolby.c
