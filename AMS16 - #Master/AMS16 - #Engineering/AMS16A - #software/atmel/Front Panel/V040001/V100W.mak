CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8.o control.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
v200w.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
v200w.o:	H:\Engineering\WBSProducts\AMS\AMS16\software\atmel\FRONTP~1\V040001\v200w.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\AMS\AMS16\software\atmel\FRONTP~1\V040001\v200w.c
common.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
common.o:	H:\Engineering\WBSProducts\AMS\AMS16\software\atmel\FRONTP~1\V040001\common.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\AMS\AMS16\software\atmel\FRONTP~1\V040001\common.c
SIEMENS8.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
SIEMENS8.o:	H:\Engineering\WBSProducts\AMS\AMS16\software\atmel\FRONTP~1\V040001\SIEMENS8.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\AMS\AMS16\software\atmel\FRONTP~1\V040001\SIEMENS8.c
control.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
control.o:	H:\Engineering\WBSProducts\AMS\AMS16\software\atmel\FRONTP~1\V040001\control.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\AMS\AMS16\software\atmel\FRONTP~1\V040001\control.c
