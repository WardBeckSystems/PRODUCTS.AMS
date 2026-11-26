CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.07" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\iccv7avr\lib -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o mode5.o SIEMENS8.o control.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatmega
v200w.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
v200w.o:	H:\AMS16\AMS82S~1\Ams8e-5\v2113\v200w.c
	$(CC) -c $(CFLAGS) H:\AMS16\AMS82S~1\Ams8e-5\v2113\v200w.c
common.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
common.o:	H:\AMS16\AMS82S~1\Ams8e-5\v2113\common.c
	$(CC) -c $(CFLAGS) H:\AMS16\AMS82S~1\Ams8e-5\v2113\common.c
mode5.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
mode5.o:	H:\AMS16\AMS82S~1\Ams8e-5\v2113\mode5.c
	$(CC) -c $(CFLAGS) H:\AMS16\AMS82S~1\Ams8e-5\v2113\mode5.c
SIEMENS8.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
SIEMENS8.o:	H:\AMS16\AMS82S~1\Ams8e-5\v2113\SIEMENS8.c
	$(CC) -c $(CFLAGS) H:\AMS16\AMS82S~1\Ams8e-5\v2113\SIEMENS8.c
control.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
control.o:	H:\AMS16\AMS82S~1\Ams8e-5\v2113\control.c
	$(CC) -c $(CFLAGS) H:\AMS16\AMS82S~1\Ams8e-5\v2113\control.c
