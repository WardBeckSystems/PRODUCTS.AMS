CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = demux3_main.o 

v100:	$(FILES)
	$(CC) -o v100 $(LFLAGS) @v100.lk   -lstudio -lcatmega
demux3_main.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
demux3_main.o:	H:\DEMUX\Demux-3\software\atmel\v100\demux3_main.c
	$(CC) -c $(CFLAGS) H:\DEMUX\Demux-3\software\atmel\v100\demux3_main.c
