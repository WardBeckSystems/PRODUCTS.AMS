/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */

/******************************************************************************
 *
 * VCSE_IBase.h
 *
 * Defines the IBase interface for VCSE 
 *
 ******************************************************************************
*/

#ifndef __VCSE_IBase_H__
#define __VCSE_IBase_H__

#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Interface header file only supported for __ADSP21000__"
#endif

#include <VCSE.h>

/*
 * Interface IID declaration
 */
#ifndef _IID___VCSE_IBase
#define _IID___VCSE_IBase

#if defined(_LANGUAGE_ASM)

__CONST_SECTION
    .weak _VCSE_IBase_IID;
    .type _VCSE_IBase_IID,STT_OBJECT;
    .var _VCSE_IBase_IID[__VCSE_REF_IID_SUBNUMBERS] = 0x9F5D8468,0xE316478C,0xBD8E886D,0x956F4C73;
    .previous;

#else // C/C++

#ifdef __cplusplus
extern "C" {
#endif

VCSE_WEAK const VCSE_RefIID VCSE_IBase_IID = {0x9F5D8468,0xE316478C,0xBD8E886D,0x956F4C73};

#ifdef __cplusplus
}
#endif

#endif // _LANGUAGE_ASM

#endif // _IID___VCSE_IBase

#if defined(_LANGUAGE_ASM)

  #define VCSE_IBase_GetInterface(P)   __INVOKE(P,VCSE_IBase,GetInterface)

#elif defined(__cplusplus)

namespace VCSE {

  interface IBase;

  #ifndef _typedef___VCSE_IBase_ptr
  #define _typedef___VCSE_IBase_ptr
  typedef ::VCSE::IBase *IBase_ptr;
  #define VCSE_IBase_ptr VCSE::IBase_ptr
  #endif // _typedef___VCSE_IBase_ptr
  interface __VCSEIFCE(VCSE_IBase)  
            __VCSETABLE_DEF((VCSE_IBase,2)) 
  IBase
  {
  public:
      virtual ::VCSE::MRESULT GetInterface(
                                const ::VCSE::RefIID  iid,
                                ::VCSE::IBase_ptr     *iptr) = 0;
  };

}

#else // C

  interface VCSE_IBase;

  #ifndef _typedef___VCSE_IBase_ptr
  #define _typedef___VCSE_IBase_ptr
  typedef interface VCSE_IBase *VCSE_IBase_ptr;
  #endif // _typedef___VCSE_IBase_ptr

  struct VCSE_IBase_methods;
  typedef interface __VCSEIFCE(VCSE_IBase) VCSE_IBase {
    struct VCSE_IBase_methods *mtable;
  } VCSE_IBase;

  struct __VCSETABLE_DEF((VCSE_IBase,2)) VCSE_IBase_methods {
    VCSE_DELTA unused1;
    void (*unused2)();
    VCSE_DELTA __GetInterface;
    VCSE_MRESULT (*GetInterface)(
                   VCSE_IBase_ptr     base,
                   const VCSE_RefIID  iid,
                   VCSE_IBase_ptr     *iptr);
  };

  #if !defined(__GENERIC__)
    #define VCSE_IBase_GetInterface(P,A1,A2) \
              __INVOKE_VARARGS((VCSE_IBase_ptr)(P),GetInterface,A1,A2)
  #else
    #define VCSE_IBase_GetInterface(P,A1,A2)                   \
        (((VCSE_IBase_ptr)(P))->mtable->GetInterface)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IBase_ptr)(P))->mtable->__GetInterface).delta),A1,A2)
  #endif

#endif // _LANGUAGE_ASM

#endif // __VCSE_IBase_H__ 

