CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -S2
FILES = dolby_com.o 

Dolby_Comm_SPI:	$(FILES)
	$(CC) -o Dolby_Comm_SPI $(LFLAGS) @Dolby_Comm_SPI.lk   -lstudio -lcatmega
dolby_com.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
dolby_com.o:	H:\ams4e\Software\DOLBYC~1\working\AUGUST~3\dolby_com.c
	$(CC) -c $(CFLAGS) H:\ams4e\Software\DOLBYC~1\working\AUGUST~3\dolby_com.c
