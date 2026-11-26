/************************************************************************
 *
 * string.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 * $Revision: 1.10 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* string.h */
#endif

#ifndef __STRING_DEFINED
#define __STRING_DEFINED

#ifndef NULL
# if defined(__cplusplus) 
#  define NULL	0
# else
#  define NULL	((void *)0)
# endif
#endif

#ifndef __SIZE_T_DEFINED
#define __SIZE_T_DEFINED
typedef unsigned long int size_t;
#endif

#if defined(__cplusplus) 
extern "C" {
#endif

void __dm *__memcpyDD(void __dm *_a, const void __dm *_b, size_t _c);
void __dm *__memcpyDP(void __dm *_a, const void __pm *_b, size_t _c);
void __pm *__memcpyPD(void __pm *_a, const void __dm *_b, size_t _c);
void __pm *__memcpyPP(void __pm *_a, const void __pm *_b, size_t _c);

#if defined(__cplusplus)
extern "C++" {

__inline void __dm *memcpy(void __dm *_a, const void __dm *_b, size_t _c)
{
  return __memcpyDD(_a, _b, _c);
}

__inline void __dm *memcpy(void __dm *_a, const void __pm *_b, size_t _c)
{
  return __memcpyDP(_a, _b, _c);
}

__inline void __pm *memcpy(void __pm *_a, const void __dm *_b, size_t _c)
{
  return __memcpyPD(_a, _b, _c);
}

__inline void __pm *memcpy(void __pm *_a, const void __pm *_b, size_t _c)
{
  return __memcpyPP(_a, _b, _c);
}

}
#else
void *memcpy(void *_a, const void *_b, size_t _c);
#if !defined(__NO_BUILTIN)
#define memcpy(a, b, c) __adi_generic("__memcpy", a, b)(a, b, c)
#endif
#endif /* __cplusplus */

void __dm *__memmoveDD(void __dm *_a, const void __dm *_b, size_t _c);
void __dm *__memmoveDP(void __dm *_a, const void __pm *_b, size_t _c);
void __pm *__memmovePD(void __pm *_a, const void __dm *_b, size_t _c);
void __pm *__memmovePP(void __pm *_a, const void __pm *_b, size_t _c);

#if defined(__cplusplus)
extern "C++" {

__inline void __dm *memmove(void __dm *_a, const void __dm *_b, size_t _c)
{
  return __memmoveDD(_a, _b, _c);
}

__inline void __dm *memmove(void __dm *_a, const void __pm *_b, size_t _c)
{
  return __memmoveDP(_a, _b, _c);
}

__inline void __pm *memmove(void __pm *_a, const void __dm *_b, size_t _c)
{
  return __memmovePD(_a, _b, _c);
}

__inline void __pm *memmove(void __pm *_a, const void __pm *_b, size_t _c)
{
  return __memmovePP(_a, _b, _c);
}

}
#else
void *memmove(void *_a, const void *_b, size_t _c);
#if !defined(__NO_BUILTIN)
#define memmove(a, b, c) __adi_generic("__memmove", a, b)(a, b, c)
#endif
#endif /* __cplusplus */

int __memcmpDD(const void __dm *, const void __dm *, size_t);
int __memcmpDP(const void __dm *, const void __pm *, size_t);
int __memcmpPD(const void __pm *, const void __dm *, size_t);
int __memcmpPP(const void __pm *, const void __pm *, size_t);

#if defined(__cplusplus)
extern "C++" {

__inline int memcmp(const void __dm *_a, const void __dm *_b, size_t _c)
{
  return __memcmpDD(_a, _b, _c);
}

__inline int memcmp(const void __dm *_a, const void __pm *_b, size_t _c)
{
  return __memcmpDP(_a, _b, _c);
}

__inline int memcmp(const void __pm *_a, const void __dm *_b, size_t _c)
{
  return __memcmpPD(_a, _b, _c);
}

__inline int memcmp(const void __pm *_a, const void __pm *_b, size_t _c)
{
  return __memcmpPP(_a, _b, _c);
}

}
#else 
int memcmp(const void *_a, const void *_b, size_t _c);
#if !defined(__NO_BUILTIN)
#define memcmp(a, b, c) __adi_generic("__memcmp", a, b)(a, b, c)
#endif
#endif /* __cplusplus */

void __dm *__memchrD(const void __dm *_a, int _b, size_t _c);
void __pm *__memchrP(const void __pm *_a, int _b, size_t _c);

#if defined(__cplusplus)
extern "C++" {

__inline void __dm *memchr(const void __dm *_a, int _b, size_t _c)
{
  return __memchrD(_a, _b, _c);
}

__inline void __pm *memchr(const void __pm *_a, int _b, size_t _c)
{
  return __memchrP(_a, _b, _c);
}

}
#else
void *memchr(const void *_a, int _b, size_t _c);
#if !defined(__NO_BUILTIN)
#define memchr(a, b, c) __adi_generic("__memchr", a)(a, b, c)
#endif
#endif /* __cplusplus */

void __dm *__memsetD(void __dm *_a, int _b, size_t _c);
void __pm *__memsetP(void __pm *_a, int _b, size_t _c);

#if defined(__cplusplus)
extern "C++" {

__inline void __dm *memset(void __dm *_a, int _b, size_t _c)
{
  return __memsetD(_a, _b, _c);
}

__inline void __pm *memset(void __pm *_a, int _b, size_t _c)
{
  return __memsetP(_a, _b, _c);
}

}
#else
void *memset(void *_a, int _b, size_t _c);
#if !defined(__NO_BUILTIN)
#define memset(a, b, c) __adi_generic("__memset", a)(a, b, c)
#endif
#endif /* __cplusplus */

char __dm * __strcpyDD(char __dm * _a, const char __dm *_b);
char __dm *	__strcpyDP(char __dm * _a, const char __pm *_b);
char __pm *	__strcpyPD(char __pm * _a, const char __dm *_b);
char __pm *	__strcpyPP(char __pm * _a, const char __pm *_b);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strcpy(char __dm *_a, const char __dm *_b)
{
  return __strcpyDD(_a, _b);
}

__inline char __dm *strcpy(char __dm *_a, const char __pm *_b)
{
  return __strcpyDP(_a, _b);
}

__inline char __pm *strcpy(char __pm *_a, const char __dm *_b)
{
  return __strcpyPD(_a, _b);
}

__inline char __pm *strcpy(char __pm *_a, const char __pm *_b)
{
  return __strcpyPP(_a, _b);
}

}
#else
char *strcpy(char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strcpy(a, b) __adi_generic("__strcpy", a, b)(a, b)
#endif
#endif /* __cplusplus */

char __dm * __strncpyDD(char __dm *_a, const char __dm *_b, size_t _c);
char __dm *	__strncpyDP(char __dm *_a, const char __pm *_b, size_t _c);
char __pm *	__strncpyPD(char __pm *_a, const char __dm *_b, size_t _c);
char __pm *	__strncpyPP(char __pm *_a, const char __pm *_b, size_t _c);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strncpy(char __dm *_a, const char __dm *_b, size_t _c)
{
  return __strncpyDD(_a, _b, _c);
}

__inline char __dm *strncpy(char __dm *_a, const char __pm *_b, size_t _c)
{
  return __strncpyDP(_a, _b, _c);
}

__inline char __pm *strncpy(char __pm *_a, const char __dm *_b, size_t _c)
{
  return __strncpyPD(_a, _b, _c);
}

__inline char __pm *strncpy(char __pm *_a, const char __pm *_b, size_t _c)
{
  return __strncpyPP(_a, _b, _c);
}

}
#else
char *strncpy(char *a, const char *b, size_t c);
#if !defined(__NO_BUILTIN)
#define strncpy(a, b, c) __adi_generic("__strncpy", a, b)(a, b, c)
#endif
#endif /* __cplusplus */

char __dm * __strcatDD(char __dm *_a, const char __dm * _b);
char __dm *	__strcatDP(char __dm *_a, const char __pm * _b);
char __pm *	__strcatPD(char __pm *_a, const char __dm * _b);
char __pm *	__strcatPP(char __pm *_a, const char __pm * _b);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strcat(char __dm *_a, const char __dm *_b)
{
  return __strcatDD(_a, _b);
}

__inline char __dm *strcat(char __dm *_a, const char __pm *_b)
{
  return __strcatDP(_a, _b);
}

__inline char __pm *strcat(char __pm *_a, const char __dm *_b)
{
  return __strcatPD(_a, _b);
}

__inline char __pm *strcat(char __pm *_a, const char __pm *_b)
{
  return __strcatPP(_a, _b);
}

}
#else
char *strcat(char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strcat(a, b) __adi_generic("__strcat", a, b)(a, b)
#endif
#endif /* __cplusplus */

char __dm * __strncatDD(char __dm *, const char __dm *, size_t _c);
char __dm *	__strncatDP(char __dm *, const char __pm *, size_t _c);
char __pm *	__strncatPD(char __pm *, const char __dm *, size_t _c);
char __pm *	__strncatPP(char __pm *, const char __pm *, size_t _c);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strncat(char __dm *_a, const char __dm *_b, size_t _c)
{
  return __strncatDD(_a, _b, _c);
}

__inline char __dm *strncat(char __dm *_a, const char __pm *_b, size_t _c)
{
  return __strncatDP(_a, _b, _c);
}

__inline char __pm *strncat(char __pm *_a, const char __dm *_b, size_t _c)
{
  return __strncatPD(_a, _b, _c);
}

__inline char __pm *strncat(char __pm *_a, const char __pm *_b, size_t _c)
{
  return __strncatPP(_a, _b, _c);
}

}
#else
char *strncat(char *a, const char *b, size_t c);
#if !defined(__NO_BUILTIN)
#define strncat(a, b, c) __adi_generic("__strncat", a, b)(a, b, c)
#endif
#endif /* __cplusplus */

int	__strcmpDD(const char __dm *_a, const char __dm *_b);
int	__strcmpDP(const char __dm *_a, const char __pm *_b);
int	__strcmpPD(const char __pm *_a, const char __dm *_b);
int	__strcmpPP(const char __pm *_a, const char __pm *_b);

#if defined(__cplusplus)
extern "C++" {

__inline int strcmp(const char __dm *_a, const char __dm *_b)
{
  return __strcmpDD(_a, _b);
}

__inline int strcmp(const char __dm *_a, const char __pm *_b)
{
  return __strcmpDP(_a, _b);
}

__inline int strcmp(const char __pm *_a, const char __dm *_b)
{
  return __strcmpPD(_a, _b);
}

__inline int strcmp(const char __pm *_a, const char __pm *_b)
{
  return __strcmpPP(_a, _b);
}

}
#else
int	strcmp(const char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strcmp(a, b) __adi_generic("__strcmp", a, b)(a, b)
#endif
#endif /* __cplusplus */

int	__strncmpDD(const char __dm *_a, const char __dm *_b, size_t _c);
int	__strncmpDP(const char __dm *_a, const char __pm *_b, size_t _c);
int	__strncmpPD(const char __pm *_a, const char __dm *_b, size_t _c);
int	__strncmpPP(const char __pm *_a, const char __pm *_b, size_t _c);

#if defined(__cplusplus)
extern "C++" {

__inline int strncmp(const char __dm *_a, const char __dm *_b, size_t _c)
{
  return __strncmpDD(_a, _b, _c);
}

__inline int strncmp(const char __dm *_a, const char __pm *_b, size_t _c)
{
  return __strncmpDP(_a, _b, _c);
}

__inline int strncmp(const char __pm *_a, const char __dm *_b, size_t _c)
{
  return __strncmpPD(_a, _b, _c);
}

__inline int strncmp(const char __pm *_a, const char __pm *_b, size_t _c)
{
  return __strncmpPP(_a, _b, _c);
}

}
#else
int	strncmpDD(const char *a, const char *b, size_t c);
#if !defined(__NO_BUILTIN)
#define strncmp(a, b, c) __adi_generic("__strncmp", a, b)(a, b, c)
#endif
#endif /* __cplusplus */

int	__strcollDD(const char __dm *_a, const char __dm *_b);
int	__strcollDP(const char __dm *_a, const char __pm *_b);
int	__strcollPD(const char __pm *_a, const char __dm *_b);
int	__strcollPP(const char __pm *_a, const char __pm *_b);

#if defined(__cplusplus)
extern "C++" {

__inline int strcoll(const char __dm *_a, const char __dm *_b)
{
  return __strcollDD(_a, _b);
}

__inline int strcoll(const char __dm *_a, const char __pm *_b)
{
  return __strcollDP(_a, _b);
}

__inline int strcoll(const char __pm *_a, const char __dm *_b)
{
  return __strcollPD(_a, _b);
}

__inline int strcoll(const char __pm *_a, const char __pm *_b)
{
  return __strcollPP(_a, _b);
}

}
#else
int	strcoll(const char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strcoll(a, b) __adi_generic("__strcoll", a, b)(a, b)
#endif
#endif /* __cplusplus */

size_t __strxfrmDD(char __dm *_a, const char __dm *_b, size_t _c);
size_t __strxfrmDP(char __dm *_a, const char __pm *_b, size_t _c);
size_t __strxfrmPD(char __pm *_a, const char __dm *_b, size_t _c);
size_t __strxfrmPP(char __pm *_a, const char __pm *_b, size_t _c);

#if defined(__cplusplus)
extern "C++" {

__inline size_t strxfrm(char __dm *_a, const char __dm *_b, size_t _c)
{
  return __strxfrmDD(_a, _b, _c);
}

__inline size_t strxfrm(char __dm *_a, const char __pm *_b, size_t _c)
{
  return __strxfrmDP(_a, _b, _c);
}

__inline size_t strxfrm(char __pm *_a, const char __dm *_b, size_t _c)
{
  return __strxfrmPD(_a, _b, _c);
}

__inline size_t strxfrm(char __pm *_a, const char __pm *_b, size_t _c)
{
  return __strxfrmPP(_a, _b, _c);
}

}
#else
size_t strxfrm(char *a, const char *b, size_t c);
#if !defined(__NO_BUILTIN)
#define strxfrm(a, b, c) __adi_generic("__strxfrm", a, b)(a, b, c)
#endif
#endif /* __cplusplus */

char __dm * __strchrD(const char __dm *_a, int _b);
char __pm *	__strchrP(const char __pm *_a, int _b);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strchr(const char __dm *_a, int _b)
{
  return __strchrD(_a, _b);
}

__inline char __pm *strchr(const char __pm *_a, int _b)
{
  return __strchrP(_a, _b);
}

}
#else
char *strchr(const char *a, int b);
#if !defined(__NO_BUILTIN)
#define strchr(a, b) __adi_generic("__strchr", a)(a, b)
#endif
#endif /* __cplusplus */

char __dm * __strrchrD(const char __dm *_a, int _b);
char __pm *	__strrchrP(const char __pm *_a, int _b);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strrchr(const char __dm *_a, int _b)
{
  return __strrchrD(_a, _b);
}

__inline char __pm *strrchr(const char __pm *_a, int _b)
{
  return __strrchrP(_a, _b);
}

}
#else
char *strrchr(const char *a, int b);
#if !defined(__NO_BUILTIN)
#define strrchr(a, b) __adi_generic("__strrchr", a)(a, b)
#endif
#endif /* __cplusplus */

size_t __strspnDD(const char __dm *_a, const char __dm *_b);
size_t __strspnDP(const char __dm *_a, const char __pm *_b);
size_t __strspnPD(const char __pm *_a, const char __dm *_b);
size_t __strspnPP(const char __pm *_a, const char __pm *_b);

#if defined(__cplusplus)
extern "C++" {

__inline size_t strspn(const char __dm *_a, const char __dm *_b)
{
  return __strspnDD(_a, _b);
}

__inline size_t strspn(const char __dm *_a, const char __pm *_b)
{
  return __strspnDP(_a, _b);
}

__inline size_t strspn(const char __pm *_a, const char __dm *_b)
{
  return __strspnPD(_a, _b);
}

__inline size_t strspn(const char __pm *_a, const char __pm *_b)
{
  return __strspnPP(_a, _b);
}

}
#else
size_t strspn(const char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strspn(a, b) __adi_generic("__strspn", a, b)(a, b)
#endif
#endif /* __cplusplus */

size_t __strcspnDD(const char __dm *_a, const char __dm * _b);
size_t __strcspnDP(const char __dm *_a, const char __pm * _b);
size_t __strcspnPD(const char __pm *_a, const char __dm * _b);
size_t __strcspnPP(const char __pm *_a, const char __pm * _b);

#if defined(__cplusplus)
extern "C++" {

__inline size_t strcspn(const char __dm *_a, const char __dm *_b)
{
  return __strcspnDD(_a, _b);
}

__inline size_t strcspn(const char __dm *_a, const char __pm *_b)
{
  return __strcspnDP(_a, _b);
}

__inline size_t strcspn(const char __pm *_a, const char __dm *_b)
{
  return __strcspnPD(_a, _b);
}

__inline size_t strcspn(const char __pm *_a, const char __pm *_b)
{
  return __strcspnPP(_a, _b);
}

}
#else
size_t strcspn(const char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strcspn(a, b) __adi_generic("__strcspn", a, b)(a, b)
#endif
#endif /* __cplusplus */

char __dm * __strpbrkDD(const char __dm *_a, const char __dm *_b);
char __dm *	__strpbrkDP(const char __dm *_a, const char __pm *_b);
char __pm *	__strpbrkPD(const char __pm *_a, const char __dm *_b);
char __pm *	__strpbrkPP(const char __pm *_a, const char __pm *_b);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strpbrk(const char __dm *_a, const char __dm *_b)
{
  return __strpbrkDD(_a, _b);
}

__inline char __dm *strpbrk(const char __dm *_a, const char __pm *_b)
{
  return __strpbrkDP(_a, _b);
}

__inline char __pm *strpbrk(const char __pm *_a, const char __dm *_b)
{
  return __strpbrkPD(_a, _b);
}

__inline char __pm *strpbrk(const char __pm *_a, const char __pm *_b)
{
  return __strpbrkPP(_a, _b);
}

}
#else
char *strpbrk(const char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strpbrk(a, b) __adi_generic("__strpbrk", a, b)(a, b)
#endif
#endif /* __cplusplus */

char __dm * __strstrDD(const char __dm *_a, const char __dm *_b);
char __dm *	__strstrDP(const char __dm *_a, const char __pm *_b);
char __pm *	__strstrPD(const char __pm *_a, const char __dm *_b);
char __pm *	__strstrPP(const char __pm *_a, const char __pm *_b);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strstr(const char __dm *_a, const char __dm *_b)
{
  return __strstrDD(_a, _b);
}

__inline char __dm *strstr(const char __dm *_a, const char __pm *_b)
{
  return __strstrDP(_a, _b);
}

__inline char __pm *strstr(const char __pm *_a, const char __dm *_b)
{
  return __strstrPD(_a, _b);
}

__inline char __pm *strstr(const char __pm *_a, const char __pm *_b)
{
  return __strstrPP(_a, _b);
}

}
#else
char *strstr(const char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strstr(a, b) __adi_generic("__strstr", a, b)(a, b)
#endif
#endif /* __cplusplus */

char __dm * __strtokDD(char __dm *_a, const char __dm *_b);
char __dm *	__strtokDP(char __dm *_a, const char __pm *_b);
char __pm *	__strtokPD(char __pm *_a, const char __dm *_b);
char __pm *	__strtokPP(char __pm *_a, const char __pm *_b);

#if defined(__cplusplus)
extern "C++" {

__inline char __dm *strtok(char __dm *_a, const char __dm *_b)
{
  return __strtokDD(_a, _b);
}

__inline char __dm *strtok(char __dm *_a, const char __pm *_b)
{
  return __strtokDP(_a, _b);
}

__inline char __pm *strtok(char __pm *_a, const char __dm *_b)
{
  return __strtokPD(_a, _b);
}

__inline char __pm *strtok(char __pm *_a, const char __pm *_b)
{
  return __strtokPP(_a, _b);
}

}
#else
char *strtok(char *a, const char *b);
#if !defined(__NO_BUILTIN)
#define strtok(a, b) __adi_generic("__strtok", a, b)(a, b)
#endif
#endif /* __cplusplus */

size_t __strlenD(const char __dm *);
size_t __strlenP(const char __pm *);

#if defined(__cplusplus)
extern "C++" {

__inline size_t strlen(const char __dm *_a)
{
  return __strlenD(_a);
}

__inline size_t strlen(const char __pm *_a)
{
  return __strlenP(_a);
}

}
#else
size_t strlen(const char *a);
#if !defined(__NO_BUILTIN)
#define strlen(a) __adi_generic("__strlen", a)(a)
#endif
#endif /* __cplusplus */

char *strerror (int);

#if defined(__cplusplus) 
} /* extern "C" */
#endif

#endif
