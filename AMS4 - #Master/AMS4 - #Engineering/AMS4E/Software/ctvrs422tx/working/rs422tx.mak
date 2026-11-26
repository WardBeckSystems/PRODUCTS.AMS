CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -S2
FILES = rs422tx.o 

rs422tx:	$(FILES)
	$(CC) -o rs422tx $(LFLAGS) @rs422tx.lk   -lstudio -lcatmega
rs422tx.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
rs422tx.o:	H:\ams4e\Software\ctvrs422tx\working\rs422tx.c
	$(CC) -c $(CFLAGS) H:\ams4e\Software\ctvrs422tx\working\rs422tx.c
