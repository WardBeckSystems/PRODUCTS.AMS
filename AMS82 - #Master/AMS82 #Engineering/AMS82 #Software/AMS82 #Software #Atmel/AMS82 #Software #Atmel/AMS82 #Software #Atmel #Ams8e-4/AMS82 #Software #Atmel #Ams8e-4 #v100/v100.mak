CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -bbootloader:0xf000.0xffff -S2
FILES = v100.o 

v100:	$(FILES)
	$(CC) -o v100 $(LFLAGS) @v100.lk   -lstudio -lcatmega
v100.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
v100.o:	H:\AMS8\Software\Atmel\Ams8e-4\v100\v100.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-4\v100\v100.c
