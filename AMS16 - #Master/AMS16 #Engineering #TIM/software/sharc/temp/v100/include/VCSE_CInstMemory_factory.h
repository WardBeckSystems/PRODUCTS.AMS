/*
 * Copyright (C) 2001-2004 Analog Devices, Inc. All Rights Reserved.
 */

/******************************************************************************
 *
 * VCSE Component Class Factory header file (C/C++): VCSE_CInstMemory_factory.h
 * provides C/C++ and assembler declarations for the
 * Create, Destroy and SizeOf functions for the component.
 *
 * Generated on Mon Mar 08 11:28:56 2004
 * by VIDL Back-end for SHARC Release 1.1.1.0
 *
 ******************************************************************************
*/

/*
 * This file contains user-alterable sections within which additions 
 * and alterations can be made which will be retained if the VIDL 
 * compiler is rerun with the same IDL definitions.
 *
 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
 ! WARNING!                                                         !
 ! Alterations made to this file outside of these sections          !
 ! will render its use incompatible as part of a VCSE component.    !
 !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
*/

#ifndef __VCSE_CInstMemory_factory_H__
#define __VCSE_CInstMemory_factory_H__


#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Component Factory header file only supported for __ADSP21000__"
#endif

//####SCF Start of component size definition, VCSE::CInstMemory::SIZEOFDEF

#ifndef _LANGUAGE_ASM
typedef struct VCSE_CInstMemory_Allocation {
        unsigned int            Length;
        void                    *Memory;
} VCSE_CInstMemory_Allocation;
#endif

//####ECF End of component size definition, VCSE::CInstMemory::SIZEOFDEF

#include "VCSE_IMemory.h"

#ifdef _LANGUAGE_ASM

  .extern _VCSE_CInstMemory_CID;
  .type _VCSE_CInstMemory_CID,STT_OBJECT;
  .extern _VCSE_CInstMemory_INSTANCESIZE;
  .type _VCSE_CInstMemory_INSTANCESIZE,STT_OBJECT;


#else  // C, C++ 
#ifdef __cplusplus
  extern "C" ::VCSE::CID VCSE_CInstMemory_CID;
  extern "C" size_t VCSE_CInstMemory_INSTANCESIZE;
#else  // C
  extern VCSE_CID VCSE_CInstMemory_CID;
  extern size_t VCSE_CInstMemory_INSTANCESIZE;
#endif

#endif /* _LANGUAGE_ASM */

#ifdef __cplusplus

    extern "C" VCSE_IBase_ptr p_VCSE_CInstMemory_IBase;
    #define VCSE_CInstMemory_Create(OUTER,IID,IPTR,IENVP,TOKEN) \
        p_VCSE_CInstMemory_IBase->GetInterface((IID),(::VCSE::IBase_ptr*)(IPTR))
    #define VCSE_CInstMemory_Destroy(IPTR) MR_OK;

#elif defined(_LANGUAGE_ASM) /* Assembler */

    .extern _p_VCSE_CInstMemory_IBase;
    .type _p_VCSE_CInstMemory_IBase,STT_OBJECT;

#else /* C */

    extern  VCSE_IBase_ptr p_VCSE_CInstMemory_IBase;
    #define VCSE_CInstMemory_Create(OUTER,IID,IPTR,IENVP,TOKEN) \
        VCSE_IBase_GetInterface((p_VCSE_CInstMemory_IBase),(IID),(VCSE_IBase_ptr*)(IPTR))
    #define VCSE_CInstMemory_Destroy(IPTR) MR_OK;

#endif /* __cplusplus */

#endif /* __VCSE_CInstMemory_factory_H__ */

