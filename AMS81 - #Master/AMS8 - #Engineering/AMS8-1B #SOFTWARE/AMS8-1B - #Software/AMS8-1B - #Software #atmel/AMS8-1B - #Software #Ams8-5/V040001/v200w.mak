CC = iccavr
CFLAGS =  -IC:\icc\include\ -IH:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-5\ATMEL\v1002 -e -D__ICC_VERSION="7.12" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -Mavr_enhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o control.o AMS8-5.o eeprom.o SIEMENS8.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatmega
v200w.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-5\ATMEL\v1002\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\AMS8-5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\mode5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\cs84xx.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\SIEMENS83.h
v200w.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\v200w.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\v200w.c
common.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-5\ATMEL\v1002\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\AMS8-5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\mode5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\cs84xx.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\SIEMENS83.h
common.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\common.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\common.c
control.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-5\ATMEL\v1002\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\AMS8-5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\mode5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\cs84xx.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\SIEMENS83.h
control.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\control.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\control.c
AMS8-5.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-5\ATMEL\v1002\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\AMS8-5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\mode5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\cs84xx.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\SIEMENS83.h
AMS8-5.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\AMS8-5.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\AMS8-5.c
eeprom.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-5\ATMEL\v1002\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\AMS8-5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\mode5.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\cs84xx.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\SIEMENS83.h
eeprom.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\eeprom.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\eeprom.c
SIEMENS8.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-5\ATMEL\v1002\eeprom.h
SIEMENS8.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\SIEMENS8.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1B\V040000\SIEMENS8.c
