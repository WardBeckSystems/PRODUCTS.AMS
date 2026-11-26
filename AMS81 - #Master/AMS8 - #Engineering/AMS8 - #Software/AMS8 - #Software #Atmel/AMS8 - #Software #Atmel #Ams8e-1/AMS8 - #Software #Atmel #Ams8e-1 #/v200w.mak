CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o altspi.o AESAudio.o dolby.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\dolby.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\AESAudio.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\altspi.h
v200w.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\v200w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\v200w.c
altspi.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\altspi.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\common.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\dolby.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\AESAudio.h
altspi.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\altspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\altspi.c
AESAudio.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\AESAudio.h C:\iccv715avr\include\iom128v.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\common.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\dolby.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\altspi.h
AESAudio.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\AESAudio.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\AESAudio.c
dolby.o: C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\dolby.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\AESAudio.h C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\altspi.h
dolby.o:	C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\dolby.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS81-mode-6\06AC0000\ATMELM~1\C050000\dolby.c
