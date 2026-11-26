/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */

/******************************************************************************
 *
 * VCSE Interface header file (C/C++): VCSE_IAlgorithm.h
 * provides C/C++ and assembler declarations for the interface
 * and macros that facilitate calling the interface's methods.
 *
 * Generated on Mon Mar 08 11:28:41 2004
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

#ifndef __VCSE_IAlgorithm_H__
#define __VCSE_IAlgorithm_H__


#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Interface header file only supported for __ADSP21000__"
#endif

#include "VCSE_IError.h"

// Interface IID declaration 
#ifndef _IID___VCSE_IAlgorithm
#define _IID___VCSE_IAlgorithm
#if defined(_LANGUAGE_ASM)

__CONST_SECTION
    .weak _VCSE_IAlgorithm_IID;
    .type _VCSE_IAlgorithm_IID,STT_OBJECT;
    .var _VCSE_IAlgorithm_IID[4] = 0xC12D56A1,0x452CD611,0xBF1400B0,0xD05CF7D9;
    .previous;

#else

#ifdef __cplusplus
extern "C" {
#endif

VCSE_WEAK const VCSE_RefIID VCSE_IAlgorithm_IID = {0xC12D56A1,0x452CD611,0xBF1400B0,0xD05CF7D9};

#ifdef __cplusplus
}
#endif

#endif //defined(_LANGUAGE_ASM)
#endif /* _IID___VCSE_IAlgorithm */

#ifdef __cplusplus

namespace VCSE {

  interface IAlgorithm;

  #ifndef _typedef___VCSE_IAlgorithm_ptr
  #define _typedef___VCSE_IAlgorithm_ptr
  typedef IAlgorithm *IAlgorithm_ptr;
  #endif /* _typedef___VCSE_IAlgorithm_ptr */

  interface 
          __VCSEIFCE(VCSE_IAlgorithm)
          __VCSETABLE_DEF(
              (VCSE_IBase,2),
              (VCSE_IAlgorithm,6))
  IAlgorithm : 
          public ::VCSE::IBase
  {
  public:
        virtual __VCSEMETHOD VCSE::MRESULT SetAlgorithmErrorInterface(
                const ::VCSE::IError_ptr ErrorReporter,
                int Level) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT Deactivate(
                ) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT Activate(
                ) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT Reset(
                ) = 0;
};

}

#elif defined(_LANGUAGE_ASM)

    #define VCSE_IAlgorithm_Reset(P) \
    __INVOKE(P,VCSE_IAlgorithm,Reset)
    #define VCSE_IAlgorithm_Activate(P) \
    __INVOKE(P,VCSE_IAlgorithm,Activate)
    #define VCSE_IAlgorithm_Deactivate(P) \
    __INVOKE(P,VCSE_IAlgorithm,Deactivate)
    #define VCSE_IAlgorithm_SetAlgorithmErrorInterface(P) \
    __INVOKE(P,VCSE_IAlgorithm,SetAlgorithmErrorInterface)
    #define VCSE_IAlgorithm_GetInterface(P) \
    __INVOKE(P,VCSE_IAlgorithm,GetInterface)


#else // C

    interface VCSE_IAlgorithm;

    #ifndef _typedef___VCSE_IAlgorithm_ptr
    #define _typedef___VCSE_IAlgorithm_ptr
    typedef interface VCSE_IAlgorithm *VCSE_IAlgorithm_ptr;
    #endif /* _typedef___VCSE_IAlgorithm_ptr */

    struct VCSE_IAlgorithm_methods;
    typedef interface __VCSEIFCE(VCSE_IAlgorithm) VCSE_IAlgorithm {
        struct VCSE_IAlgorithm_methods *mtable;
    } VCSE_IAlgorithm;

    typedef struct VCSE_IAlgorithm_VCSEPROPS
    {
        void *m;
    } VCSE_IAlgorithm_VCSEPROPS;



    struct 
            __VCSETABLE_DEF(
                (VCSE_IBase,2),
                (VCSE_IAlgorithm,6))
    VCSE_IAlgorithm_methods {
        VCSE_DELTA unused1;
        void (*unused2)();
        VCSE_DELTA __GetInterface;
        __VCSEMETHOD VCSE_MRESULT (*GetInterface)(
                VCSE_IBase_ptr base,
                const VCSE_RefIID iid,
                VCSE_IBase_ptr *iptr);
        VCSE_DELTA __SetAlgorithmErrorInterface;
        __VCSEMETHOD VCSE_MRESULT (*SetAlgorithmErrorInterface)(
                VCSE_IBase_ptr base,
                const VCSE_IError_ptr ErrorReporter,
                int Level);
        VCSE_DELTA __Deactivate;
        __VCSEMETHOD VCSE_MRESULT (*Deactivate)(
                VCSE_IBase_ptr base);
        VCSE_DELTA __Activate;
        __VCSEMETHOD VCSE_MRESULT (*Activate)(
                VCSE_IBase_ptr base);
        VCSE_DELTA __Reset;
        __VCSEMETHOD VCSE_MRESULT (*Reset)(
                VCSE_IBase_ptr base);
    };

    #define VCSE_IAlgorithm_Reset(P) \
    __INVOKE_NOARGS((VCSE_IAlgorithm_ptr)(P),Reset)

    #define VCSE_IAlgorithm_Activate(P) \
    __INVOKE_NOARGS((VCSE_IAlgorithm_ptr)(P),Activate)

    #define VCSE_IAlgorithm_Deactivate(P) \
    __INVOKE_NOARGS((VCSE_IAlgorithm_ptr)(P),Deactivate)

    #if !defined(__GENERIC__)
        #define VCSE_IAlgorithm_SetAlgorithmErrorInterface(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_IAlgorithm_ptr)(P),SetAlgorithmErrorInterface,A1,A2)
    #else
        #define VCSE_IAlgorithm_SetAlgorithmErrorInterface(P,A1,A2) \
        (((VCSE_IAlgorithm_ptr)(P))->mtable->SetAlgorithmErrorInterface)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IAlgorithm_ptr)(P))->mtable->__SetAlgorithmErrorInterface).delta),A1,A2)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_IAlgorithm_GetInterface(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_IAlgorithm_ptr)(P),GetInterface,A1,A2)
    #else
        #define VCSE_IAlgorithm_GetInterface(P,A1,A2) \
        (((VCSE_IAlgorithm_ptr)(P))->mtable->GetInterface)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IAlgorithm_ptr)(P))->mtable->__GetInterface).delta),A1,A2)
    #endif


#endif // __cplusplus

#endif /* __VCSE_IAlgorithm_H__ */

