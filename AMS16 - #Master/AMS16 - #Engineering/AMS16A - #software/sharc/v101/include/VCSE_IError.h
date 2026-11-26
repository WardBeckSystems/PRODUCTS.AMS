/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */

/******************************************************************************
 *
 * VCSE Interface header file (C/C++): VCSE_IError.h
 * provides C/C++ and assembler declarations for the interface
 * and macros that facilitate calling the interface's methods.
 *
 * Generated on Mon Mar 08 11:28:42 2004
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

#ifndef __VCSE_IError_H__
#define __VCSE_IError_H__


#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Interface header file only supported for __ADSP21000__"
#endif

#include "VCSE_IBase.h"
// -------- typedefs start -------
#ifdef __cplusplus

namespace VCSE {

    #ifndef _typedef___VCSE_ErrorLevel
    #define _typedef___VCSE_ErrorLevel
    enum ErrorLevel {
        ErrorSyslog = 1,
        ErrorDebug = 2,
        ErrorWarning = 4,
        ErrorFatal = 8
    };
    #endif /* _typedef___VCSE_ErrorLevel */

}

#elif !defined(_LANGUAGE_ASM) // C

#ifndef _typedef___VCSE_ErrorLevel
#define _typedef___VCSE_ErrorLevel
enum VCSE_ErrorLevel {
    VCSE_ErrorSyslog = 1,
    VCSE_ErrorDebug = 2,
    VCSE_ErrorWarning = 4,
    VCSE_ErrorFatal = 8
};
#endif /* _typedef___VCSE_ErrorLevel */


#else // _LANGUAGE_ASM

#ifndef _typedef___VCSE_ErrorLevel
#define _typedef___VCSE_ErrorLevel
#define VCSE_ErrorSyslog 0x1
#define VCSE_ErrorDebug 0x2
#define VCSE_ErrorWarning 0x4
#define VCSE_ErrorFatal 0x8
#endif /* _typedef___VCSE_ErrorLevel */


#endif //__cplusplus
// --------  typedefs end  -------

// Interface IID declaration 
#ifndef _IID___VCSE_IError
#define _IID___VCSE_IError
#if defined(_LANGUAGE_ASM)

__CONST_SECTION
    .weak _VCSE_IError_IID;
    .type _VCSE_IError_IID,STT_OBJECT;
    .var _VCSE_IError_IID[4] = 0xC32D56A1,0x452CD611,0xBF1400B0,0xD05CF7D9;
    .previous;

#else

#ifdef __cplusplus
extern "C" {
#endif

VCSE_WEAK const VCSE_RefIID VCSE_IError_IID = {0xC32D56A1,0x452CD611,0xBF1400B0,0xD05CF7D9};

#ifdef __cplusplus
}
#endif

#endif //defined(_LANGUAGE_ASM)
#endif /* _IID___VCSE_IError */

#ifdef __cplusplus

namespace VCSE {

  interface IError;

  #ifndef _typedef___VCSE_IError_ptr
  #define _typedef___VCSE_IError_ptr
  typedef IError *IError_ptr;
  #endif /* _typedef___VCSE_IError_ptr */

  interface 
          __VCSEIFCE(VCSE_IError)
          __VCSETABLE_DEF(
              (VCSE_IBase,2),
              (VCSE_IError,3))
  IError : 
          public ::VCSE::IBase
  {
  public:
        virtual __VCSEMETHOD VCSE::MRESULT Error(
                const VCSE::IBase_ptr RepInterface,
                const enum ::VCSE::ErrorLevel Level,
                int Code,
                unsigned int Length,
                const unsigned char *ErrInfo) = 0;
};

}

#elif defined(_LANGUAGE_ASM)

    #define VCSE_IError_Error(P) \
    __INVOKE(P,VCSE_IError,Error)
    #define VCSE_IError_GetInterface(P) \
    __INVOKE(P,VCSE_IError,GetInterface)


#else // C

    interface VCSE_IError;

    #ifndef _typedef___VCSE_IError_ptr
    #define _typedef___VCSE_IError_ptr
    typedef interface VCSE_IError *VCSE_IError_ptr;
    #endif /* _typedef___VCSE_IError_ptr */

    struct VCSE_IError_methods;
    typedef interface __VCSEIFCE(VCSE_IError) VCSE_IError {
        struct VCSE_IError_methods *mtable;
    } VCSE_IError;

    typedef struct VCSE_IError_VCSEPROPS
    {
        void *m;
    } VCSE_IError_VCSEPROPS;



    struct 
            __VCSETABLE_DEF(
                (VCSE_IBase,2),
                (VCSE_IError,3))
    VCSE_IError_methods {
        VCSE_DELTA unused1;
        void (*unused2)();
        VCSE_DELTA __GetInterface;
        __VCSEMETHOD VCSE_MRESULT (*GetInterface)(
                VCSE_IBase_ptr base,
                const VCSE_RefIID iid,
                VCSE_IBase_ptr *iptr);
        VCSE_DELTA __Error;
        __VCSEMETHOD VCSE_MRESULT (*Error)(
                VCSE_IBase_ptr base,
                const VCSE_IBase_ptr RepInterface,
                const enum VCSE_ErrorLevel Level,
                int Code,
                unsigned int Length,
                const unsigned char ErrInfo[Length]);
    };

    #if !defined(__GENERIC__)
        #define VCSE_IError_Error(P,A1,A2,A3,A4,A5) \
        __INVOKE_VARARGS((VCSE_IError_ptr)(P),Error,A1,A2,A3,A4,A5)
    #else
        #define VCSE_IError_Error(P,A1,A2,A3,A4,A5) \
        (((VCSE_IError_ptr)(P))->mtable->Error)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IError_ptr)(P))->mtable->__Error).delta),A1,A2,A3,A4,A5)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_IError_GetInterface(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_IError_ptr)(P),GetInterface,A1,A2)
    #else
        #define VCSE_IError_GetInterface(P,A1,A2) \
        (((VCSE_IError_ptr)(P))->mtable->GetInterface)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IError_ptr)(P))->mtable->__GetInterface).delta),A1,A2)
    #endif


#endif // __cplusplus

#endif /* __VCSE_IError_H__ */

