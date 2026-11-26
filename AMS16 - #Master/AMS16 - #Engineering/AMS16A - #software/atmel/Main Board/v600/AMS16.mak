CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm -Wf-const_is_flash -DCONST="" 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = ams16.o altera.o common.o dolby.o eeprom.o gennum.o sharc.o uart0.o gs2962.o gs2970a.o gspi.o altspi.o 

AMS16:	$(FILES)
	$(CC) -o AMS16 $(LFLAGS) @AMS16.lk   -lstudio -lcatm128
ams16.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\uart0.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altera.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\sharc.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\dolby.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gennum.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altspi.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gs2962.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gs2970A.h
ams16.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\ams16.c
altera.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altera.h
altera.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altera.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altera.c
common.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h
common.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.c
dolby.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\dolby.h
dolby.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\dolby.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\dolby.c
eeprom.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\eeprom.h
eeprom.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\eeprom.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\eeprom.c
gennum.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gennum.h
gennum.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gennum.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gennum.c
sharc.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\sharc.h
sharc.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\sharc.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\sharc.c
uart0.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\uart0.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\eeprom.h
uart0.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\uart0.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\uart0.c
gs2962.o: C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gs2962.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gspi.h
gs2962.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gs2962.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gs2962.c
gs2970a.o: C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gs2970a.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gspi.h
gs2970a.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gs2970a.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gs2970a.c
gspi.o: C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gspi.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altspi.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h
gspi.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gspi.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\gspi.c
altspi.o: C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altspi.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\common.h
altspi.o:	C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altspi.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\TIMCLA~1\Desktop\NEWFOL~1\v600\altspi.c
