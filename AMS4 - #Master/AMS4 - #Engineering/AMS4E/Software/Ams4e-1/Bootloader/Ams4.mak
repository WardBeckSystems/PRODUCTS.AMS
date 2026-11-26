CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -bbootloader:0x1e000.0x20000 -S2
FILES = ams4e.o 

Ams4:	$(FILES)
	$(CC) -o Ams4 $(LFLAGS) @Ams4.lk   -lstudio -lcatmega
ams4e.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
ams4e.o:	H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
	$(CC) -c $(CFLAGS) H:\ams4e\Software\Ams4e-1\Bootloader\ams4e.c
