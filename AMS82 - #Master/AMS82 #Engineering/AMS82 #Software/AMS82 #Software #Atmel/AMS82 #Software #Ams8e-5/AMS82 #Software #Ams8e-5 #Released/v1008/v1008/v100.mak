CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v100w.o 

V100:	$(FILES)
	$(CC) -o V100 $(LFLAGS) @V100.lk   -lstudio -lcatm128
v100w.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
v100w.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v1008\v100w.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v1008\v100w.c
