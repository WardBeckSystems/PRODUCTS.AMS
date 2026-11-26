CC = iccavr
CFLAGS =  -IC:\icc\include\ -IH:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent -e -D__ICC_VERSION="7.12" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -Mavr_enhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8-3.o control.o AMS82.o mode5.o uart.o settings.o 

V200:	$(FILES)
	$(CC) -o V200 $(LFLAGS) @V200.lk   -lstudio -lcatmega
v200w.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\AMS82.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\settings.h
v200w.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\v200w.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\v200w.c
common.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h
common.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\common.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\common.c
SIEMENS8-3.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h
SIEMENS8-3.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\SIEMENS8-3.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\SIEMENS8-3.c
control.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h
control.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\control.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\control.c
AMS82.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\AMS82.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\settings.h
AMS82.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\AMS82.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\AMS82.c
mode5.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h
mode5.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\mode5.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\mode5.c
uart.o: C:\iccv7avrv712\include\iom128v.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\AMS82.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\settings.h
uart.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\uart.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\uart.c
settings.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\AMS82.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\settings.h
settings.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\settings.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS82\V040000\settings.c
