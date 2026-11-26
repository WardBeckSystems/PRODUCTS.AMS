CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -S2
FILES = SD403.o 

SD403:	$(FILES)
	$(CC) -o SD403 $(LFLAGS) @SD403.lk   -lstudio -lcatmega
SD403.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
SD403.o:	C:\Ward-Beck\Products\AMS4E\Software\SD403\working\SD403.c
	$(CC) -c $(CFLAGS) C:\Ward-Beck\Products\AMS4E\Software\SD403\working\SD403.c
