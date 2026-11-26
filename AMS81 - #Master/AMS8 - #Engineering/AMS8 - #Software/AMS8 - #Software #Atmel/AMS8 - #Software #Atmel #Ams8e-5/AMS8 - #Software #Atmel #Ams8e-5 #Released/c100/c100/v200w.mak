CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA -DATMega128  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8.o control.o mode5.o mode6.o 

v200w:	$(FILES)
	$(CC) -o v200w $(LFLAGS) @v200w.lk   -lstudio -lcatmega
v200w.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
v200w.o:	H:\AMS8\Software\Atmel\Ams8e-5\c100\v200w.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\c100\v200w.c
common.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
common.o:	H:\AMS8\Software\Atmel\Ams8e-5\c100\common.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\c100\common.c
SIEMENS8.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
SIEMENS8.o:	H:\AMS8\Software\Atmel\Ams8e-5\c100\SIEMENS8.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\c100\SIEMENS8.c
control.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
control.o:	H:\AMS8\Software\Atmel\Ams8e-5\c100\control.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\c100\control.c
mode5.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
mode5.o:	H:\AMS8\Software\Atmel\Ams8e-5\c100\mode5.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\c100\mode5.c
mode6.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
mode6.o:	H:\AMS8\Software\Atmel\Ams8e-5\c100\mode6.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\c100\mode6.c
