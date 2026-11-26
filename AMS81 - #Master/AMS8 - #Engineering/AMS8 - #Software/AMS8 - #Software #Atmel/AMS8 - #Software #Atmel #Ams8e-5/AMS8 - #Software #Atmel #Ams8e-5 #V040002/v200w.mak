CC = iccavr
CFLAGS =  -IC:\icc\include\ -IH:\Engineering\WBSProducts\AMS\AMS8\Software\Atmel\Ams8e-5\04VA0001 -e -D__ICC_VERSION="7.12" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -Mavr_enhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8.o control.o AMS8-5.o mode5.o uart.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatmega
v200w.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\AMS8-5.h
v200w.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\v200w.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\v200w.c
common.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\AMS8-5.h
common.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\common.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\common.c
SIEMENS8.o: C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h
SIEMENS8.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\SIEMENS8.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\SIEMENS8.c
control.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\AMS8-5.h
control.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\control.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\control.c
AMS8-5.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\AMS8-5.h
AMS8-5.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\AMS8-5.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\AMS8-5.c
mode5.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\AMS8-5.h
mode5.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\mode5.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\mode5.c
uart.o: C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\common.h C:\iccv7avrv712\include\iom128v.h C:\iccv7avrv712\include\macros.h C:\iccv7avrv712\include\eeprom.h C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\AMS8-5.h
uart.o:	C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\uart.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\Adam\AMS8-A~2\AMS8-1\V040001\uart.c
