CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -S2
FILES = Timer.o 

TimerInterrupt:	$(FILES)
	$(CC) -o TimerInterrupt $(LFLAGS) @TimerInterrupt.lk   -lstudio -lcatmega
Timer.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
Timer.o:	H:\ams4e\Software\TimerInterrupt\Timer.c
	$(CC) -c $(CFLAGS) H:\ams4e\Software\TimerInterrupt\Timer.c
