CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -S2
FILES = v105w.o 

v105:	$(FILES)
	$(CC) -o v105 $(LFLAGS) @v105.lk   -lstudio -lcatmega
v105w.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
v105w.o:	H:\AMS8\Software\Atmel\Ams8e-4\v1052\v105w.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-4\v1052\v105w.c
