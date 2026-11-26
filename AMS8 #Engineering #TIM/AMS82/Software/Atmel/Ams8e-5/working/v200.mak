CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o control.o mode5.o SIEMENS8-3.o AMS82.o 

V200:	$(FILES)
	$(CC) -o V200 $(LFLAGS) @V200.lk   -lstudio -lcatm128
v200w.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\AMS82.h
v200w.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\v200w.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\v200w.c
common.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
common.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\common.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\common.c
control.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
control.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\control.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\control.c
mode5.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
mode5.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\mode5.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\mode5.c
SIEMENS8-3.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
SIEMENS8-3.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\SIEMENS8-3.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\SIEMENS8-3.c
AMS82.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\AMS82.h
AMS82.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\AMS82.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\working\AMS82.c
