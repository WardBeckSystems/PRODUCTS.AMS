CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x1e000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v107w.o bootloader.o 

V107:	$(FILES)
	$(CC) -o V107 $(LFLAGS) @V107.lk   -lstudio -lcatm128
v107w.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
v107w.o:	C:\Ali\Projects\AMS82\ams8e-1\v1074\v107w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\ams8e-1\v1074\v107w.c
bootloader.o:	C:\Ali\Projects\AMS82\ams8e-1\v1074\bootloader.s
	$(CC) -c $(ASFLAGS) C:\Ali\Projects\AMS82\ams8e-1\v1074\bootloader.s
