CC = iccavr
CFLAGS =  -IC:\icc\include\ -IH:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o control.o mode5.o SIEMENS8-3.o AMS82.o settings.o 

V200:	$(FILES)
	$(CC) -o V200 $(LFLAGS) @V200.lk   -lstudio -lcatm128
v200w.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\AMS82.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\settings.h
v200w.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\v200w.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\v200w.c
common.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
common.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\common.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\common.c
control.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
control.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\control.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\control.c
mode5.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
mode5.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\mode5.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\mode5.c
SIEMENS8-3.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
SIEMENS8-3.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\SIEMENS8-3.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\SIEMENS8-3.c
AMS82.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\AMS82.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\settings.h
AMS82.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\AMS82.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\AMS82.c
settings.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\AMS82.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\settings.h
settings.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\settings.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent\settings.c
