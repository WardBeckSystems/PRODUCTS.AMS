CC = iccavr
CFLAGS =  -IC:\iccv7avr715\include -e -D__ICC_VERSION="7.15" -DATMEGA -D_EE_EXTIO -DAT90CAN128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\iccv7avr715\lib -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x94.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o control.o mode5.o SIEMENS8-3.o AMS82.o settings.o mode6.o 

V200:	$(FILES)
	$(CC) -o V200 $(LFLAGS) @V200.lk   -lstudio -lcatm128
v200w.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.h
v200w.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\v200w.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\v200w.c
common.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.h
common.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\common.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\common.c
control.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.h
control.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\control.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\control.c
mode5.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.h
mode5.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\mode5.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\mode5.c
SIEMENS8-3.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.h
SIEMENS8-3.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\SIEMENS8-3.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\SIEMENS8-3.c
AMS82.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.h
AMS82.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.c
settings.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\AMS82.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.h
settings.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\settings.c
mode6.o: C:\iccv7avr\include\ioCAN128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
mode6.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\mode6.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\c106can\mode6.c
