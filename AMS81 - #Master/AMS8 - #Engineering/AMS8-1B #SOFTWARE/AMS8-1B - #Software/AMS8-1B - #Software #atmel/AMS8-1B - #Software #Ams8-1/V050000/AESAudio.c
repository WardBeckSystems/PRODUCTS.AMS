#include "AESAudio.h"


/******************************************************************************/
/* Name: aesAudioLockStatus
/* Desc: 
/*
/*
/*
/*
/*
/******************************************************************************/
unsigned char aesReadLockStatus(void)
{
 		unsigned char temp = 0;
		temp = alteraRead(AESLOCKADDRESS);
		return alteraRead(AESLOCKADDRESS);

}