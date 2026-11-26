/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */

/******************************************************************************
 *
 * VCSE Interface header file (C/C++): VCSE_IMemory.h
 * provides C/C++ and assembler declarations for the interface
 * and macros that facilitate calling the interface's methods.
 *
 * Generated on Mon Mar 08 11:28:43 2004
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

#ifndef __VCSE_IMemory_H__
#define __VCSE_IMemory_H__


#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Interface header file only supported for __ADSP21000__"
#endif

#include "VCSE_IBase.h"
// -------- typedefs start -------
#ifdef __cplusplus

namespace VCSE {

    #ifndef _typedef___VCSE_MemType
    #define _typedef___VCSE_MemType
    enum MemType {
        MemAnyType = 0,
        MemPrimary = 1,
        MemSecondary = 2,
        MemExternal = 4,
        MemBank = 8
    };
    #endif /* _typedef___VCSE_MemType */

    #ifndef _typedef___VCSE_MemLifetime
    #define _typedef___VCSE_MemLifetime
    enum MemLifetime {
        MemAnyLifetime = 0,
        MemScratch = 1,
        MemPersistent = 2
    };
    #endif /* _typedef___VCSE_MemLifetime */

    #ifndef _typedef___VCSE_MemContext
    #define _typedef___VCSE_MemContext
    enum MemContext {
        MemInstance = 1,
        MemWorking = 2
    };
    #endif /* _typedef___VCSE_MemContext */

    #ifndef __struct___VCSE__MemRequest
    #define __struct___VCSE__MemRequest
    struct _MemRequest {
        unsigned int Length;
        unsigned short Alignment;
        unsigned short TypeFlags;
        unsigned short LifetimeFlags;
        unsigned short Context;
        char BankName[32];
    } ;
    #endif /* __struct___VCSE__MemRequest */

    #ifndef _typedef___VCSE_MemRequest
    #define _typedef___VCSE_MemRequest
    typedef struct VCSE::_MemRequest MemRequest;
    #endif /* _typedef___VCSE_MemRequest */

}

#elif !defined(_LANGUAGE_ASM) // C

#ifndef _typedef___VCSE_MemType
#define _typedef___VCSE_MemType
enum VCSE_MemType {
    VCSE_MemAnyType = 0,
    VCSE_MemPrimary = 1,
    VCSE_MemSecondary = 2,
    VCSE_MemExternal = 4,
    VCSE_MemBank = 8
};
#endif /* _typedef___VCSE_MemType */

#ifndef _typedef___VCSE_MemLifetime
#define _typedef___VCSE_MemLifetime
enum VCSE_MemLifetime {
    VCSE_MemAnyLifetime = 0,
    VCSE_MemScratch = 1,
    VCSE_MemPersistent = 2
};
#endif /* _typedef___VCSE_MemLifetime */

#ifndef _typedef___VCSE_MemContext
#define _typedef___VCSE_MemContext
enum VCSE_MemContext {
    VCSE_MemInstance = 1,
    VCSE_MemWorking = 2
};
#endif /* _typedef___VCSE_MemContext */

#ifndef __struct___VCSE__MemRequest
#define __struct___VCSE__MemRequest
struct VCSE__MemRequest {
    unsigned int Length;
    unsigned short Alignment;
    unsigned short TypeFlags;
    unsigned short LifetimeFlags;
    unsigned short Context;
    char BankName[32];
} ;
#endif /* __struct___VCSE__MemRequest */

#ifndef _typedef___VCSE_MemRequest
#define _typedef___VCSE_MemRequest
typedef struct VCSE__MemRequest VCSE_MemRequest;
#endif /* _typedef___VCSE_MemRequest */


#else // _LANGUAGE_ASM

#ifndef _typedef___VCSE_MemType
#define _typedef___VCSE_MemType
#define VCSE_MemAnyType 0x0
#define VCSE_MemPrimary 0x1
#define VCSE_MemSecondary 0x2
#define VCSE_MemExternal 0x4
#define VCSE_MemBank 0x8
#endif /* _typedef___VCSE_MemType */

#ifndef _typedef___VCSE_MemLifetime
#define _typedef___VCSE_MemLifetime
#define VCSE_MemAnyLifetime 0x0
#define VCSE_MemScratch 0x1
#define VCSE_MemPersistent 0x2
#endif /* _typedef___VCSE_MemLifetime */

#ifndef _typedef___VCSE_MemContext
#define _typedef___VCSE_MemContext
#define VCSE_MemInstance 0x1
#define VCSE_MemWorking 0x2
#endif /* _typedef___VCSE_MemContext */


#endif //__cplusplus
// --------  typedefs end  -------

// Interface IID declaration 
#ifndef _IID___VCSE_IMemory
#define _IID___VCSE_IMemory
#if defined(_LANGUAGE_ASM)

__CONST_SECTION
    .weak _VCSE_IMemory_IID;
    .type _VCSE_IMemory_IID,STT_OBJECT;
    .var _VCSE_IMemory_IID[4] = 0x50453146,0xF737D611,0xBF1500B0,0xD05CF7D9;
    .previous;

#else

#ifdef __cplusplus
extern "C" {
#endif

VCSE_WEAK const VCSE_RefIID VCSE_IMemory_IID = {0x50453146,0xF737D611,0xBF1500B0,0xD05CF7D9};

#ifdef __cplusplus
}
#endif

#endif //defined(_LANGUAGE_ASM)
#endif /* _IID___VCSE_IMemory */

#ifdef __cplusplus

namespace VCSE {

  interface IMemory;

  #ifndef _typedef___VCSE_IMemory_ptr
  #define _typedef___VCSE_IMemory_ptr
  typedef IMemory *IMemory_ptr;
  #endif /* _typedef___VCSE_IMemory_ptr */

  interface 
          __VCSEIFCE(VCSE_IMemory)
          __VCSETABLE_DEF(
              (VCSE_IBase,2),
              (VCSE_IMemory,4))
  IMemory : 
          public ::VCSE::IBase
  {
  public:
        virtual __VCSEMETHOD VCSE::MRESULT Free(
                const VCSE::ADDRESS Allocation,
                const VCSE::HANDLE Token) = 0;
        virtual __VCSEMETHOD VCSE::MRESULT Allocate(
                const ::VCSE::MemRequest *Request,
                const VCSE::HANDLE Token,
                VCSE::ADDRESS *Allocation) = 0;
};

}

#elif defined(_LANGUAGE_ASM)

    #define VCSE_IMemory_Allocate(P) \
    __INVOKE(P,VCSE_IMemory,Allocate)
    #define VCSE_IMemory_Free(P) \
    __INVOKE(P,VCSE_IMemory,Free)
    #define VCSE_IMemory_GetInterface(P) \
    __INVOKE(P,VCSE_IMemory,GetInterface)


#else // C

    interface VCSE_IMemory;

    #ifndef _typedef___VCSE_IMemory_ptr
    #define _typedef___VCSE_IMemory_ptr
    typedef interface VCSE_IMemory *VCSE_IMemory_ptr;
    #endif /* _typedef___VCSE_IMemory_ptr */

    struct VCSE_IMemory_methods;
    typedef interface __VCSEIFCE(VCSE_IMemory) VCSE_IMemory {
        struct VCSE_IMemory_methods *mtable;
    } VCSE_IMemory;

    typedef struct VCSE_IMemory_VCSEPROPS
    {
        void *m;
    } VCSE_IMemory_VCSEPROPS;



    struct 
            __VCSETABLE_DEF(
                (VCSE_IBase,2),
                (VCSE_IMemory,4))
    VCSE_IMemory_methods {
        VCSE_DELTA unused1;
        void (*unused2)();
        VCSE_DELTA __GetInterface;
        __VCSEMETHOD VCSE_MRESULT (*GetInterface)(
                VCSE_IBase_ptr base,
                const VCSE_RefIID iid,
                VCSE_IBase_ptr *iptr);
        VCSE_DELTA __Free;
        __VCSEMETHOD VCSE_MRESULT (*Free)(
                VCSE_IBase_ptr base,
                const VCSE_ADDRESS Allocation,
                const VCSE_HANDLE Token);
        VCSE_DELTA __Allocate;
        __VCSEMETHOD VCSE_MRESULT (*Allocate)(
                VCSE_IBase_ptr base,
                const VCSE_MemRequest *Request,
                const VCSE_HANDLE Token,
                VCSE_ADDRESS *Allocation);
    };

    #if !defined(__GENERIC__)
        #define VCSE_IMemory_Allocate(P,A1,A2,A3) \
        __INVOKE_VARARGS((VCSE_IMemory_ptr)(P),Allocate,A1,A2,A3)
    #else
        #define VCSE_IMemory_Allocate(P,A1,A2,A3) \
        (((VCSE_IMemory_ptr)(P))->mtable->Allocate)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IMemory_ptr)(P))->mtable->__Allocate).delta),A1,A2,A3)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_IMemory_Free(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_IMemory_ptr)(P),Free,A1,A2)
    #else
        #define VCSE_IMemory_Free(P,A1,A2) \
        (((VCSE_IMemory_ptr)(P))->mtable->Free)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IMemory_ptr)(P))->mtable->__Free).delta),A1,A2)
    #endif

    #if !defined(__GENERIC__)
        #define VCSE_IMemory_GetInterface(P,A1,A2) \
        __INVOKE_VARARGS((VCSE_IMemory_ptr)(P),GetInterface,A1,A2)
    #else
        #define VCSE_IMemory_GetInterface(P,A1,A2) \
        (((VCSE_IMemory_ptr)(P))->mtable->GetInterface)((VCSE_IBase_ptr)((char*)(P) + (((VCSE_IMemory_ptr)(P))->mtable->__GetInterface).delta),A1,A2)
    #endif


#endif // __cplusplus

#endif /* __VCSE_IMemory_H__ */

