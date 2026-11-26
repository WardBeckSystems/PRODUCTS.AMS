CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o bootloader.o dolby.o altera.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.h H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.h
v200w.o:	H:\AMS8\Software\Atmel\Ams8e-1\v3000\v200w.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-1\v3000\v200w.c
bootloader.o:	H:\AMS8\Software\Atmel\Ams8e-1\v3000\bootloader.s
	$(CC) -c $(ASFLAGS) H:\AMS8\Software\Atmel\Ams8e-1\v3000\bootloader.s
dolby.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.h
dolby.o:	H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-1\v3000\dolby.c
altera.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\AMS8\Software\Atmel\Ams8e-1\v3000\common.h H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.h
altera.o:	H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-1\v3000\altera.c
