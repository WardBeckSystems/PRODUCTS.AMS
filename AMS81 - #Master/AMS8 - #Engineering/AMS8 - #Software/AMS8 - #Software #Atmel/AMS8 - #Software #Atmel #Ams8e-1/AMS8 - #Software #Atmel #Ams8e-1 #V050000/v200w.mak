CC = iccavr
CFLAGS =  -IC:\iccv7avr\include -IH:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\iccv7avr\lib -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o altspi.o AESAudio.o dolby.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\dolby.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\AESAudio.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\altspi.h
v200w.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\v200w.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\v200w.c
altspi.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\altspi.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\common.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\dolby.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\AESAudio.h
altspi.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\altspi.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\altspi.c
AESAudio.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\AESAudio.h C:\iccv7avr\include\iom128v.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\common.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\dolby.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\altspi.h
AESAudio.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\AESAudio.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\AESAudio.c
dolby.o: H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\dolby.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\AESAudio.h H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\altspi.h
dolby.o:	H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\dolby.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\atmel\ams8e-1\vcurrent\dolby.c
