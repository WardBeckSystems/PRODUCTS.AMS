CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x10000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8.o control.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
v200w.o: C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h C:\iccv7avr715\include\eeprom.h
v200w.o:	H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\FRONTP~1\V5003G~1\v200w.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\FRONTP~1\V5003G~1\v200w.c
common.o: C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h C:\iccv7avr715\include\eeprom.h
common.o:	H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\FRONTP~1\V5003G~1\common.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\FRONTP~1\V5003G~1\common.c
SIEMENS8.o: C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h C:\iccv7avr715\include\eeprom.h
SIEMENS8.o:	H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\FRONTP~1\V5003G~1\SIEMENS8.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\FRONTP~1\V5003G~1\SIEMENS8.c
control.o: C:\iccv7avr715\include\iom128v.h C:\iccv7avr715\include\macros.h C:\iccv7avr715\include\eeprom.h
control.o:	H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\FRONTP~1\V5003G~1\control.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD23AMS163GSDIUpgrade\Adam\AMS16\software\atmel\FRONTP~1\V5003G~1\control.c
