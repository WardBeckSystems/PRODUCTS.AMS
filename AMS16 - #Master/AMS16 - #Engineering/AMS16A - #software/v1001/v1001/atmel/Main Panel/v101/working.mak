CC = iccavr
CFLAGS =  -IC:\iccv7avr715\include -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\iccv7avr715\lib -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = v100.o sharc.o altera.o eeprom.o uart0.o spi.o common.o gennum.o 

WORKING:	$(FILES)
	$(CC) -o WORKING $(LFLAGS) @WORKING.lk   -lstudio -lcatm128
v100.o: H:\AMS16\software\atmel\MAINBO~1\working\common.h C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h H:\AMS16\software\atmel\MAINBO~1\working\eeprom.h C:\iccv7avr715\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\working\altera.h H:\AMS16\software\atmel\MAINBO~1\working\sharc.h H:\AMS16\software\atmel\MAINBO~1\working\spi.h H:\AMS16\software\atmel\MAINBO~1\working\uart0.h H:\AMS16\software\atmel\MAINBO~1\working\gennum.h
v100.o:	H:\AMS16\software\atmel\MAINBO~1\working\v100.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\working\v100.c
sharc.o: H:\AMS16\software\atmel\MAINBO~1\working\common.h C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h H:\AMS16\software\atmel\MAINBO~1\working\eeprom.h C:\iccv7avr715\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\working\altera.h H:\AMS16\software\atmel\MAINBO~1\working\sharc.h H:\AMS16\software\atmel\MAINBO~1\working\spi.h H:\AMS16\software\atmel\MAINBO~1\working\uart0.h H:\AMS16\software\atmel\MAINBO~1\working\gennum.h
sharc.o:	H:\AMS16\software\atmel\MAINBO~1\working\sharc.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\working\sharc.c
altera.o: H:\AMS16\software\atmel\MAINBO~1\working\common.h C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h H:\AMS16\software\atmel\MAINBO~1\working\eeprom.h C:\iccv7avr715\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\working\altera.h H:\AMS16\software\atmel\MAINBO~1\working\sharc.h H:\AMS16\software\atmel\MAINBO~1\working\spi.h H:\AMS16\software\atmel\MAINBO~1\working\uart0.h H:\AMS16\software\atmel\MAINBO~1\working\gennum.h
altera.o:	H:\AMS16\software\atmel\MAINBO~1\working\altera.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\working\altera.c
eeprom.o: H:\AMS16\software\atmel\MAINBO~1\working\common.h C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h H:\AMS16\software\atmel\MAINBO~1\working\eeprom.h C:\iccv7avr715\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\working\altera.h H:\AMS16\software\atmel\MAINBO~1\working\sharc.h H:\AMS16\software\atmel\MAINBO~1\working\spi.h H:\AMS16\software\atmel\MAINBO~1\working\uart0.h H:\AMS16\software\atmel\MAINBO~1\working\gennum.h
eeprom.o:	H:\AMS16\software\atmel\MAINBO~1\working\eeprom.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\working\eeprom.c
uart0.o: H:\AMS16\software\atmel\MAINBO~1\working\common.h C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h H:\AMS16\software\atmel\MAINBO~1\working\eeprom.h C:\iccv7avr715\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\working\altera.h H:\AMS16\software\atmel\MAINBO~1\working\sharc.h H:\AMS16\software\atmel\MAINBO~1\working\spi.h H:\AMS16\software\atmel\MAINBO~1\working\uart0.h H:\AMS16\software\atmel\MAINBO~1\working\gennum.h
uart0.o:	H:\AMS16\software\atmel\MAINBO~1\working\uart0.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\working\uart0.c
spi.o: H:\AMS16\software\atmel\MAINBO~1\working\common.h C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h H:\AMS16\software\atmel\MAINBO~1\working\eeprom.h C:\iccv7avr715\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\working\altera.h H:\AMS16\software\atmel\MAINBO~1\working\sharc.h H:\AMS16\software\atmel\MAINBO~1\working\spi.h H:\AMS16\software\atmel\MAINBO~1\working\uart0.h H:\AMS16\software\atmel\MAINBO~1\working\gennum.h
spi.o:	H:\AMS16\software\atmel\MAINBO~1\working\spi.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\working\spi.c
common.o: H:\AMS16\software\atmel\MAINBO~1\working\common.h C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h H:\AMS16\software\atmel\MAINBO~1\working\eeprom.h C:\iccv7avr715\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\working\altera.h H:\AMS16\software\atmel\MAINBO~1\working\sharc.h H:\AMS16\software\atmel\MAINBO~1\working\spi.h H:\AMS16\software\atmel\MAINBO~1\working\uart0.h H:\AMS16\software\atmel\MAINBO~1\working\gennum.h
common.o:	H:\AMS16\software\atmel\MAINBO~1\working\common.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\working\common.c
gennum.o: H:\AMS16\software\atmel\MAINBO~1\working\common.h C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h H:\AMS16\software\atmel\MAINBO~1\working\eeprom.h C:\iccv7avr715\include\eeprom.h H:\AMS16\software\atmel\MAINBO~1\working\altera.h H:\AMS16\software\atmel\MAINBO~1\working\sharc.h H:\AMS16\software\atmel\MAINBO~1\working\spi.h H:\AMS16\software\atmel\MAINBO~1\working\uart0.h H:\AMS16\software\atmel\MAINBO~1\working\gennum.h
gennum.o:	H:\AMS16\software\atmel\MAINBO~1\working\gennum.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\atmel\MAINBO~1\working\gennum.c
