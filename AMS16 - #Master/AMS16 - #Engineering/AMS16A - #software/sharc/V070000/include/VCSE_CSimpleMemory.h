/*
 * Simple IMemory implementation (uses malloc/free) for use in component
 * test harnesses.
*/
#ifndef __VCSE_CSimpleMemory_factory_H__
#define __VCSE_CSimpleMemory_factory_H__

#if !defined(__ADSP21000__) && !defined(__GENERIC__)
#error "Header file only supported for __ADSP21000__"
#endif

#include "VCSE.h"
#include "VCSE_IMemory.h"


#ifdef __cplusplus

extern "C" {

  VCSE_MRESULT VCSE_CSimpleMemory_Create(
          const VCSE_IBase_ptr outer,
          const VCSE_RefIID iid,
          VCSE_IBase_ptr *iptr,
          const VCSE_IBase_ptr ienvp,
          const VCSE_HANDLE token);
  VCSE_MRESULT VCSE_CSimpleMemory_SizeOf(
          size_t *obj_size);
  VCSE_MRESULT VCSE_CSimpleMemory_Destroy(
          const VCSE_IBase_ptr iptr);

}

namespace VCSE {

  namespace CSimpleMemory {

      component CSimpleMemory :
              public ::VCSE::IMemory
      {
      protected:
          __VCSEMETHOD VCSE::MRESULT GetInterface(
                  const VCSE::RefIID iid,
                  VCSE::IBase_ptr *iptr);
          __VCSEMETHOD VCSE::MRESULT Allocate(
                  const ::VCSE::MemRequest *Request,
                  const VCSE::HANDLE Token,
                  VCSE::ADDRESS *Allocation);
          __VCSEMETHOD VCSE::MRESULT Free(
                  const VCSE::ADDRESS Allocation,
                  const VCSE::HANDLE Token);
          friend VCSE::MRESULT (::VCSE_CSimpleMemory_Create)(
                  const VCSE::IBase_ptr outer,
                  const VCSE::RefIID iid,
                  VCSE::IBase_ptr *iptr,
                  const VCSE::IBase_ptr ienvp,
                  const VCSE::HANDLE token);
          friend VCSE::MRESULT (::VCSE_CSimpleMemory_SizeOf)(
                  size_t *obj_size);
          friend VCSE::MRESULT (::VCSE_CSimpleMemory_Destroy)(
                  const VCSE::IBase_ptr iptr);
      private:
      };

      __VCSEMETHOD VCSE::MRESULT CSimpleMemory::GetInterface(
              const VCSE::RefIID iid,
              VCSE::IBase_ptr *iptr)
      {
          /*
           * GetInterface method for supplying the requested interface
           */

	  static const ::VCSE::RefIID *iidtab[] = {
		  &VCSE_IBase_IID,
		  &VCSE_IMemory_IID,
		  NULL};
	  switch (iid_index(iid,iidtab)) {
		case 0: /* VCSE_IBase_IID */
		case 1: /* VCSE_IMemory_IID */
			*iptr = reinterpret_cast< ::VCSE::IBase_ptr >(
				 static_cast< ::VCSE::IMemory_ptr >(this));
			break;
		default:
			return (VCSE_MRESULT)MR_NOT_SUPPORTED;
	  }
          return (VCSE_MRESULT)MR_OK;
      }

      __VCSEMETHOD VCSE::MRESULT CSimpleMemory::Allocate(
              const ::VCSE::MemRequest *Request,
              const VCSE::HANDLE Token,
              VCSE::ADDRESS *Allocation)
      {
          *Allocation = (VCSE::ADDRESS)malloc(Request->Length);
          return  (*Allocation) ? MR_OK : MR_NO_MEMORY;
      }

      __VCSEMETHOD VCSE::MRESULT CSimpleMemory::Free(
              const VCSE::ADDRESS Allocation,
              const VCSE::HANDLE Token)
      {
          if (Allocation) free((void*)Allocation);
              return MR_OK;
      }

  }

}


extern "C"   {

      VCSE::MRESULT VCSE_CSimpleMemory_Create(
              const VCSE::IBase_ptr outer,
              const VCSE::RefIID iid,
              VCSE::IBase_ptr *iptr,
              const VCSE::IBase_ptr ienvp,
              const VCSE::HANDLE token)
      {
          /*
           * Class Factory function for creating/assigning and 
           * returning a pointer to the requested interface
           */

          ::VCSE::MRESULT mr;
          ::VCSE::CSimpleMemory::CSimpleMemory *p_CSimpleMemory=0;

          p_CSimpleMemory = new ::VCSE::CSimpleMemory::CSimpleMemory;
          if ( p_CSimpleMemory == NULL )
              return (VCSE_MRESULT)MR_NO_MEMORY;

          mr =  p_CSimpleMemory->GetInterface(iid,iptr);

          return mr;
      }

      VCSE::MRESULT VCSE_CSimpleMemory_SizeOf(
              size_t *obj_size)
      {
          /*
           * Returns the size of component
           */
          *obj_size = sizeof(::VCSE::CSimpleMemory::CSimpleMemory);
          return (VCSE_MRESULT)MR_OK;
      }

      VCSE::MRESULT VCSE_CSimpleMemory_Destroy(
              const VCSE::IBase_ptr iptr)
      {
          /*
           * Destructor function to remove an instance of the component 
           */

          ::VCSE::MRESULT mr;
          if ( iptr == NULL )
              return (VCSE_MRESULT)MR_BAD_IFCE_PTR;

          ::VCSE::IBase_ptr p_IBase;
          mr = iptr->GetInterface(VCSE_IBase_IID,&p_IBase);
          if ( MR_FAILURE(mr) )
              return mr;

          ::VCSE::CSimpleMemory::CSimpleMemory *p_CSimpleMemory = reinterpret_cast < ::VCSE::CSimpleMemory::CSimpleMemory*>(
                         p_IBase
                         );

          delete p_CSimpleMemory;
          return (VCSE_MRESULT)MR_OK;
      }

}

#else /* __cplusplus */

component  VCSE_CSimpleMemory {

    struct VCSE_IMemory_methods *VCSE_IMemory;

};


static __VCSEMETHOD VCSE_MRESULT VCSE_CSimpleMemory_Allocate(
        VCSE_IBase_ptr base,
        const VCSE_MemRequest *Request,
        const VCSE_HANDLE Token,
        VCSE_ADDRESS *Allocation)
{
    *Allocation = (VCSE_ADDRESS)malloc(Request->Length);
    return  (*Allocation) ? MR_OK : MR_NO_MEMORY;
}

static __VCSEMETHOD VCSE_MRESULT VCSE_CSimpleMemory_Free(
        VCSE_IBase_ptr base,
        const VCSE_ADDRESS Allocation,
        const VCSE_HANDLE Token)
{
    if (Allocation) free((void*)Allocation);
        return MR_OK;
}

static VCSE_MRESULT VCSE_CSimpleMemory_GetInterface(
        VCSE_IBase_ptr base,
        const VCSE_RefIID iid,
        VCSE_IBase_ptr *iptr)
{
    /*
     * GetInterface method for supplying the requested interface
     */

    __ASSIGN_THIS_POINTER(__this,VCSE_CSimpleMemory);
    static const VCSE_RefIID *iidtab[] = {
  	  &VCSE_IBase_IID,
  	  &VCSE_IMemory_IID,
  	  NULL};
    switch (iid_index(iid,iidtab)) {
  	case 0: /* VCSE_IBase_IID */
  	case 1: /* VCSE_IMemory_IID */
  		*iptr = REINTERPRET_CAST(VCSE_IBase_ptr,
  			   STATIC_CAST(VCSE_IMemory,__this));
  		break;
  	default:
  		return (VCSE_MRESULT)MR_NOT_SUPPORTED;
    }
    return (VCSE_MRESULT)MR_OK;
}


#undef DELTA
#define DELTA -(int)offsetof(struct VCSE_CSimpleMemory,VCSE_IMemory)
static __VCSETABLE struct VCSE_IMemory_methods VCSE_CSimpleMemory_VCSE_IMemory_method_table = {
    {0,0}, 0,
    {DELTA,0}, VCSE_CSimpleMemory_GetInterface,
    {DELTA,0}, VCSE_CSimpleMemory_Free,
    {DELTA,0}, VCSE_CSimpleMemory_Allocate,
};

#undef DELTA


VCSE_MRESULT VCSE_CSimpleMemory_Create(
        const VCSE_IBase_ptr outer,
        const VCSE_RefIID iid,
        VCSE_IBase_ptr *iptr,
        const VCSE_IBase_ptr ienvp,
        const VCSE_HANDLE token)
{
    /*
     * Class Factory function for creating/assigning and 
     * returning a pointer to the requested interface
     */

    VCSE_MRESULT mr;
    component VCSE_CSimpleMemory *p_CSimpleMemory;

    p_CSimpleMemory = (component VCSE_CSimpleMemory*)malloc(sizeof(component VCSE_CSimpleMemory));
    if ( p_CSimpleMemory == NULL )
        return (VCSE_MRESULT)MR_NO_MEMORY;


    p_CSimpleMemory->VCSE_IMemory = &VCSE_CSimpleMemory_VCSE_IMemory_method_table;

    mr = VCSE_CSimpleMemory_GetInterface((VCSE_IBase_ptr)p_CSimpleMemory,iid,iptr);
    return mr;
}

VCSE_MRESULT VCSE_CSimpleMemory_SizeOf(
        size_t *obj_size)
{
    /*
     * Returns the size of component
     */
    *obj_size = sizeof(struct VCSE_CSimpleMemory);
        return (VCSE_MRESULT)MR_OK;
}

VCSE_MRESULT VCSE_CSimpleMemory_Destroy(
        const VCSE_IBase_ptr iptr)
{
    /*
     * Destructor function to remove an instance of the component 
     */

    VCSE_IBase_ptr p_IBase;
    component VCSE_CSimpleMemory *p_CSimpleMemory;
    VCSE_MRESULT mr;
    if ( iptr == NULL )
        return (VCSE_MRESULT)MR_BAD_IFCE_PTR;

    mr = VCSE_IBase_GetInterface(iptr,VCSE_IBase_IID,&p_IBase);
    if ( MR_FAILURE(mr) )
        return mr;

    p_CSimpleMemory = __UPCAST(p_IBase, component VCSE_CSimpleMemory*);

    free(p_CSimpleMemory);
    return (VCSE_MRESULT)MR_OK;
}

#endif /* __cplusplus */


#endif /* __VCSE_CSimpleMemory_factory_H__ */
