CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -S2
FILES = ams4e-2.o 

Ams4e-2:	$(FILES)
	$(CC) -o Ams4e-2 $(LFLAGS) @Ams4e-2.lk   -lstudio -lcatmega
ams4e-2.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
ams4e-2.o:	H:\ams4e\Software\Ams4e-2\prototype2\trial1\ams4e-2.c
	$(CC) -c $(CFLAGS) H:\ams4e\Software\Ams4e-2\prototype2\trial1\ams4e-2.c
