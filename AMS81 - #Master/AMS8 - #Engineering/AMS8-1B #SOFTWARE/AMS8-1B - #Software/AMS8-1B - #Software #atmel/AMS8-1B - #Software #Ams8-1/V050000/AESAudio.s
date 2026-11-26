	.module AESAudio.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\software\AMS8-1B\ATMEL\AMS8E-1\v1001\AESAudio.c
	.dbfunc e aesReadLockStatus _aesReadLockStatus fc
;           temp -> R10
	.even
_aesReadLockStatus::
	st -y,R10
	.dbline -1
	.dbline 14
; #include "AESAudio.h"
; 
; 
; /******************************************************************************/
; /* Name: aesAudioLockStatus
; /* Desc: 
; /*
; /*
; /*
; /*
; /*
; /******************************************************************************/
; unsigned char aesReadLockStatus(void)
; {
	.dbline 15
;  		unsigned char temp = 0;
	.dbline 16
; 		temp = alteraRead(AESLOCKADDRESS);
	clr R16
	xcall _alteraRead
	mov R10,R16
	.dbline 17
; 		return alteraRead(AESLOCKADDRESS);
	clr R16
	xcall _alteraRead
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbend
; 
; }
