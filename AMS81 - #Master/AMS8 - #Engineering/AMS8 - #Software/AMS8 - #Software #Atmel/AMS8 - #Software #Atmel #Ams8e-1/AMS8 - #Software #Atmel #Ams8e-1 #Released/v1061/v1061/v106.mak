CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v106w.o bootloader.o 

v106:	$(FILES)
	$(CC) -o v106 $(LFLAGS) @v106.lk   -lstudio -lcatmega
v106w.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
v106w.o:	H:\AMS8\Software\Atmel\Ams8e-1\v1061\v106w.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-1\v1061\v106w.c
bootloader.o:	H:\AMS8\Software\Atmel\Ams8e-1\v1061\bootloader.s
	$(CC) -c $(ASFLAGS) H:\AMS8\Software\Atmel\Ams8e-1\v1061\bootloader.s
