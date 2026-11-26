/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */

/******************************************************************************
 *
 * VCSE Interface header file (C/C++): VCSE_IName.h
 * provides C/C++ and assembler declarations for the interface
 * and macros that facilitate calling the interface's methods.
 *
 * Generated on Mon Mar 08 11:28:44 2004
 * by VIDL Back-end for SHARC Release 1.1.1.0
 *
 ******************************************************************************
*/

/*
 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 ! WARNING!                                                         !
 ! The contents of this file contain no user-alterable sections.    !
 ! Alterations made to this file will render its use incompatible   !
 ! with VCSE components. Any alterations will not be retained if    !
 ! the VIDL compiler is rerun with the same IDL definitions.        !
 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
*/

#ifndef __VCSE_IName_H__
#define __VCSE_IName_H__


#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Interface header file only supported for __ADSP21000__"
#endif

#include "VCSE_IBase.h"

// Interface IID declaration 
#ifndef _IID___VCSE_IName
#define _IID___VCSE_IName
#if defined(_LANGUAGE_ASM)

__CONST_SECTION
    .weak _VCSE_IName_IID;
    .type _VCSE_IName_IID,STT_OBJECT;
    .var _VCSE_IName_IID[4] = 0xC62D56A1,0x452CD611,0xBF1400B0,0xD05CF7D9;
    .previous;

#else

#ifdef __cplusplus
extern "C" {
#endif

VCSE_WEAK const VCSE_RefIID VCSE_IName_IID = {0xC62D56A1,0x452CD611,0xBF1400B0,0xD05CF7D9};

#ifdef __cplusplus
}
#endif

#endif //defined(_LANGUAGE_ASM)
#endif /* _IID___VCSE_IName */

#ifdef __cplusplus

namespace VCSE {

  interface IName;

  #ifndef _typedef___VCSE_IName_ptr
  #define _typedef___VCSE_IName_ptr
  typedef IName *IName_ptr;
  #endif /* _typedef___VCSE_IName_ptr */

  interface 
          __VCSEIFCE(VCSE_IName)
          __VCSETABLE_DEF(
              (VCSE_IBase,2),
              (VCSE_IName,5))
  IName : 
          public ::VCSE::IBase
  {
  public:
        virtual __VCSEMETHOD VCSE::MRESULT GetLength(
                int *Length) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT GetName(
                int Length,
                char *Name) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT SetName(
                const char *Name) = 0;
};

}

#elif defined(_LANGUAGE_ASM)

    #define VCSE_IName_SetName(P) \
    __INVOKE(P,VCSE_IName,SetName)
    #define VCSE_IName_GetName(P) \
    __INVOKE(P,VCSE_IName,GetName)
    #define VCSE_IName_GetLength(P) \
    __INVOKE(P,VCSE_IName,GetLength)
    #define VCSE_IName_GetInterface(P) \
    __INVOKE(P,VCSE_IName,GetInterface)


#else // C

    interface VCSE_IName;

    #ifndef _typedef___VCSE_IName_ptr
    #define _typedef___VCSE_IName_ptr
    typedef interface VCSE_IName *VCSE_IName_ptr;
    #endif /* _typedef___VCSE_IName_ptr */

    struct VCSE_IName_methods;
    typedef interface __VCSEIFCE(VCSE_IName) VCSE_IName {
        struct VCSE_IName_methods *mtable;
    } VCSE_IName;

    typedef struct VCSE_IName_VCSEPROPS
    {
        void *m;
    } VCSE_IName_VCSEPROPS;



    struct 
            __VCSETABLE_DEF(
                (VCSE_IBase,2),
                (VCSE_IName,5))
    VCSE_IName_methods {
        VCSE_DELTA unused1;
        void (*unused2)();
        VCSE_DELTA __GetInterface;
        __VCSEMETHOD VCSE_MRESULT (*GetInterface)(
                VCSE_IBase_ptr base,
                const VCSE_RefIID iid,
                VCSE_IBase_ptr *iptr);
        VCSE_DELTA __GetLength;
        __VCSEMETHOD VCSE_MRESULT (*GetLength)(
                VCSE_IBase_ptr base,
                int *Length);
        VCSE_DELTA __GetName;
        __VCSEMETHOD VCSE_MRESULT (*GetName)(
                VCSE_IBase_ptr base,
                int Length,
                char Name[Length]);
        VCSE_DELTA __SetName;
        __VCSEMETHOD VCSE_MRESULT (*SetName)(
                VCSE_IBase_ptr base,
                const char Name[]);
    };

    #if !defined(__GENERIC__)
        #define VCSE_IName_SetName(P,A1) \
        __INVOKE_VARARGS((VCSE_IName_ptr)(P),SetName,A1)
    #else
        #define VCSE_IName_SetName(P,A1) \
        (((VCSE_IName_ptr)(P))->mtable->SetName)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IName_ptr)(P))->mtable->__SetName).delta),A1)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_IName_GetName(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_IName_ptr)(P),GetName,A1,A2)
    #else
        #define VCSE_IName_GetName(P,A1,A2) \
        (((VCSE_IName_ptr)(P))->mtable->GetName)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IName_ptr)(P))->mtable->__GetName).delta),A1,A2)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_IName_GetLength(P,A1) \
        __INVOKE_VARARGS((VCSE_IName_ptr)(P),GetLength,A1)
    #else
        #define VCSE_IName_GetLength(P,A1) \
        (((VCSE_IName_ptr)(P))->mtable->GetLength)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IName_ptr)(P))->mtable->__GetLength).delta),A1)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_IName_GetInterface(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_IName_ptr)(P),GetInterface,A1,A2)
    #else
        #define VCSE_IName_GetInterface(P,A1,A2) \
        (((VCSE_IName_ptr)(P))->mtable->GetInterface)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IName_ptr)(P))->mtable->__GetInterface).delta),A1,A2)
    #endif


#endif // __cplusplus

#endif /* __VCSE_IName_H__ */

