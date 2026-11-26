CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -bbootloader:0xF000.0xFFFF -S2
FILES = v100.o 

Ams8:	$(FILES)
	$(CC) -o Ams8 $(LFLAGS) @Ams8.lk   -lstudio -lcatmega
v100.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
v100.o:	H:\AMS8\Software\Atmel\Ams8e-1\v100\v100.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-1\v100\v100.c
