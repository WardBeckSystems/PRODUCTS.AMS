CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.07" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -Mavr_enhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\iccv7avr\lib -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatmega
v200w.o: C:\icc\include\iom128v.h C:\icc\include\macros.h C:\icc\include\eeprom.h
v200w.o:	H:\AMS16\software\ams16-9\atmel\v100\v200w.c
	$(CC) -c $(CFLAGS) H:\AMS16\software\ams16-9\atmel\v100\v200w.c
