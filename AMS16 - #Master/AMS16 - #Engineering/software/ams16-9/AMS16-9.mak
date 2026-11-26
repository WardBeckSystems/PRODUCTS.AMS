CC = iccavr
LIB = ilibw
CFLAGS =  -e -D__ICC_VERSION="7.18B" -D_EE_EXTIO -DATMega1280  -l -g -MLongJump -MHasMul -MEnhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS) 
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0xe4.0x10000 -dram_end:0x21ff -bdata:0x200.0x21ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = ams16-9test.o altera.o 

AMS16-9:	$(FILES)
	$(CC) -o AMS16-9 $(LFLAGS) @AMS16-9.lk   -lcatm128
ams16-9test.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h .\common.h .\altera.h .\uart0.h
ams16-9test.o:	ams16-9test.c
	$(CC) -c $(CFLAGS) ams16-9test.c
altera.o: .\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h .\altera.h .\uart0.h
altera.o:	altera.c
	$(CC) -c $(CFLAGS) altera.c
