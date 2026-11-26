CC = iccavr
CFLAGS =  -IC:\icc\include\ -IH:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8.o control.o AMS8-5.o mode5.o uart.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\AMS8-5.h
v200w.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\v200w.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\v200w.c
common.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\AMS8-5.h
common.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\common.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\common.c
SIEMENS8.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
SIEMENS8.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\SIEMENS8.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\SIEMENS8.c
control.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\AMS8-5.h
control.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\control.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\control.c
AMS8-5.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\AMS8-5.h
AMS8-5.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\AMS8-5.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\AMS8-5.c
mode5.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\AMS8-5.h
mode5.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\mode5.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\mode5.c
uart.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\AMS8-5.h
uart.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\uart.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS81-AEM\atmel\ams8e-5\v2200_ali\uart.c
