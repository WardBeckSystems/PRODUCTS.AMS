CC = iccavr
CFLAGS =  -IC:\ICC\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\ICC\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -S2
FILES = ams4e.o 

ams4e:	$(FILES)
	$(CC) -o ams4e $(LFLAGS) @ams4e.lk   -lstudio -lcatmega
ams4e.o: C:/ICC/include/iom128v.h C:/ICC/include/macros.h
ams4e.o:	H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
	$(CC) -c $(CFLAGS) H:\ams4e\Software\Ams4e-1\BootTestFile\ams4e.c
