#ifndef VDK_PUBLIC_H_
#define VDK_PUBLIC_H_
 
#ifdef __EXCEPTIONS
#error "VDK does not support exceptions"
#endif
 
#ifndef __VDK_CPP_NAMES__
#define __VDK_CPP_NAMES__
#ifndef __cplusplus
	 
#ifdef __ECC__
#define  VDK_PushCriticalRegion					PushCriticalRegion__3VDKFv
#else
#define _VDK_PushCriticalRegion					_PushCriticalRegion__3VDKFv
#endif
#ifdef __ECC__
#define  VDK_PopCriticalRegion					PopCriticalRegion__3VDKFv
#else
#define _VDK_PopCriticalRegion					_PopCriticalRegion__3VDKFv
#endif
#ifdef __ECC__
#define  VDK_PopNestedCriticalRegions			 	PopNestedCriticalRegions__3VDKFv
#else
#define _VDK_PopNestedCriticalRegions				_PopNestedCriticalRegions__3VDKFv
#endif
	 
#ifdef __ECC__
#define	 VDK_PushUnscheduledRegion	   			PushUnscheduledRegion__3VDKFv
#else
#define	_VDK_PushUnscheduledRegion	   			_PushUnscheduledRegion__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_PopUnscheduledRegion				PopUnscheduledRegion__3VDKFv
#else
#define	_VDK_PopUnscheduledRegion				_PopUnscheduledRegion__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_PopNestedUnscheduledRegions		 	PopNestedUnscheduledRegions__3VDKFv
#else
#define	_VDK_PopNestedUnscheduledRegions			_PopNestedUnscheduledRegions__3VDKFv
#endif
	 
#ifdef __ECC__
#define	 VDK_GetUptime						GetUptime__3VDKFv
#else
#define	_VDK_GetUptime						_GetUptime__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_GetThreadID					GetThreadID__3VDKFv
#else
#define	_VDK_GetThreadID					_GetThreadID__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_GetThreadStatus					GetThreadStatus__3VDKF8ThreadID
#else
#define	_VDK_GetThreadStatus					_GetThreadStatus__3VDKF8ThreadID
#endif
#ifdef __ECC__
#define	 VDK_GetThreadType					GetThreadType__3VDKF8ThreadID
#else
#define	_VDK_GetThreadType					_GetThreadType__3VDKF8ThreadID
#endif
#ifdef __ECC__
#define	 VDK_GetThreadHandle					GetThreadHandle__3VDKFv
#else
#define	_VDK_GetThreadHandle					_GetThreadHandle__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_GetVersion						GetVersion__3VDKFv
#else
#define	_VDK_GetVersion						_GetVersion__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_LogHistoryEvent					LogHistoryEvent__3VDKFQ2_3VDK11HistoryEnumi
#else
#define	_VDK_LogHistoryEvent					_LogHistoryEvent__3VDKFQ2_3VDK11HistoryEnumi
#endif
																										
	 																	
																										
#ifdef __ECC__
#define	 VDK_CreateThread					CreateThread__3VDKF10ThreadType
#else
#define	_VDK_CreateThread					_CreateThread__3VDKF10ThreadType
#endif
#ifdef __ECC__
#define	 VDK_CreateThreadEx						CreateThreadEx__3VDKFPQ2_3VDK19ThreadCreationBlock
#else
#define	_VDK_CreateThreadEx						_CreateThreadEx__3VDKFPQ2_3VDK19ThreadCreationBlock
#endif
#ifdef __ECC__
#define	 VDK_DestroyThread					DestroyThread__3VDKF8ThreadIDb
#else
#define	_VDK_DestroyThread					_DestroyThread__3VDKF8ThreadIDb
#endif
#ifdef __ECC__
#define	 VDK_FreeDestroyedThreads				FreeDestroyedThreads__3VDKFv
#else
#define	_VDK_FreeDestroyedThreads				_FreeDestroyedThreads__3VDKFv
#endif
	 
#ifdef __ECC__
#define	 VDK_DispatchThreadError				DispatchThreadError__3VDKFQ2_3VDK11SystemErrori
#else
#define	_VDK_DispatchThreadError				_DispatchThreadError__3VDKFQ2_3VDK11SystemErrori
#endif
#ifdef __ECC__
#define	 VDK_SetThreadError					SetThreadError__3VDKFQ2_3VDK11SystemErrori	   				   
#else
#define	_VDK_SetThreadError					_SetThreadError__3VDKFQ2_3VDK11SystemErrori	   				   
#endif
#ifdef __ECC__
#define	 VDK_ClearThreadError					ClearThreadError__3VDKFv
#else
#define	_VDK_ClearThreadError					_ClearThreadError__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_GetLastThreadError					GetLastThreadError__3VDKFv
#else
#define	_VDK_GetLastThreadError					_GetLastThreadError__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_GetLastThreadErrorValue			 	GetLastThreadErrorValue__3VDKFv
#else
#define	_VDK_GetLastThreadErrorValue				_GetLastThreadErrorValue__3VDKFv
#endif
	 
#ifdef __ECC__
#define	 VDK_GetPriority					GetPriority__3VDKF8ThreadID
#else
#define	_VDK_GetPriority					_GetPriority__3VDKF8ThreadID
#endif
#ifdef __ECC__
#define	 VDK_ResetPriority					ResetPriority__3VDKF8ThreadID
#else
#define	_VDK_ResetPriority					_ResetPriority__3VDKF8ThreadID
#endif
#ifdef __ECC__
#define	 VDK_SetPriority					SetPriority__3VDKF8ThreadIDQ2_3VDK8Priority
#else
#define	_VDK_SetPriority					_SetPriority__3VDKF8ThreadIDQ2_3VDK8Priority
#endif
	 
#ifdef __ECC__
#define	 VDK_Yield						Yield__3VDKFv
#else
#define	_VDK_Yield						_Yield__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_Sleep						Sleep__3VDKFUi
#else
#define	_VDK_Sleep						_Sleep__3VDKFUi
#endif
	 
#ifdef __ECC__
#define	 VDK_CreateSemaphore					CreateSemaphore__3VDKFUiN31
#else
#define	_VDK_CreateSemaphore					_CreateSemaphore__3VDKFUiN31
#endif
#ifdef __ECC__
#define	 VDK_DestroySemaphore					DestroySemaphore__3VDKF11SemaphoreID
#else
#define	_VDK_DestroySemaphore					_DestroySemaphore__3VDKF11SemaphoreID
#endif
#ifdef __ECC__
#define	 VDK_PendSemaphore					PendSemaphore__3VDKF11SemaphoreIDUi
#else
#define	_VDK_PendSemaphore					_PendSemaphore__3VDKF11SemaphoreIDUi
#endif
#ifdef __ECC__
#define	 VDK_PostSemaphore					PostSemaphore__3VDKF11SemaphoreID
#else
#define	_VDK_PostSemaphore					_PostSemaphore__3VDKF11SemaphoreID
#endif
#ifdef __ECC__
#define	 VDK_GetSemaphoreValue					GetSemaphoreValue__3VDKF11SemaphoreID
#else
#define	_VDK_GetSemaphoreValue					_GetSemaphoreValue__3VDKF11SemaphoreID
#endif
#ifdef __ECC__
#define	 VDK_MakePeriodic					MakePeriodic__3VDKF11SemaphoreIDUiT2
#else
#define	_VDK_MakePeriodic					_MakePeriodic__3VDKF11SemaphoreIDUiT2
#endif
#ifdef __ECC__
#define	 VDK_RemovePeriodic					RemovePeriodic__3VDKF11SemaphoreID
#else
#define	_VDK_RemovePeriodic					_RemovePeriodic__3VDKF11SemaphoreID
#endif
	 
#ifdef __ECC__
#define	 VDK_PendEvent						PendEvent__3VDKF7EventIDUi
#else
#define	_VDK_PendEvent						_PendEvent__3VDKF7EventIDUi
#endif
#ifdef __ECC__
#define	 VDK_GetEventValue					GetEventValue__3VDKF7EventID
#else
#define	_VDK_GetEventValue					_GetEventValue__3VDKF7EventID
#endif
#ifdef __ECC__
#define	 VDK_SetEventBit					SetEventBit__3VDKF10EventBitID
#else
#define	_VDK_SetEventBit					_SetEventBit__3VDKF10EventBitID
#endif
#ifdef __ECC__
#define	 VDK_ClearEventBit					ClearEventBit__3VDKF10EventBitID
#else
#define	_VDK_ClearEventBit					_ClearEventBit__3VDKF10EventBitID
#endif
#ifdef __ECC__
#define	 VDK_GetEventBitValue					GetEventBitValue__3VDKF10EventBitID
#else
#define	_VDK_GetEventBitValue					_GetEventBitValue__3VDKF10EventBitID
#endif
#ifdef __ECC__
#define	 VDK_GetEventData					GetEventData__3VDKF7EventID
#else
#define	_VDK_GetEventData					_GetEventData__3VDKF7EventID
#endif
#ifdef __ECC__
#define	 VDK_LoadEvent						LoadEvent__3VDKF7EventIDQ2_3VDK9EventData
#else
#define	_VDK_LoadEvent						_LoadEvent__3VDKF7EventIDQ2_3VDK9EventData
#endif
	 
#ifdef __ECC__
#define	 VDK_OpenDevice						OpenDevice__3VDKF4IOIDPc
#else
#define	_VDK_OpenDevice						_OpenDevice__3VDKF4IOIDPc
#endif
#ifdef __ECC__
#define	 VDK_CloseDevice					CloseDevice__3VDKFUi
#else
#define	_VDK_CloseDevice					_CloseDevice__3VDKFUi
#endif
#ifdef __ECC__
#define	 VDK_SyncRead						SyncRead__3VDKFUiPcN21
#else
#define	_VDK_SyncRead						_SyncRead__3VDKFUiPcN21
#endif
#ifdef __ECC__
#define	 VDK_SyncWrite						SyncWrite__3VDKFUiPcN21
#else
#define	_VDK_SyncWrite						_SyncWrite__3VDKFUiPcN21
#endif
#ifdef __ECC__
#define	 VDK_DeviceIOCtl					DeviceIOCtl__3VDKFUiPvPc
#else
#define	_VDK_DeviceIOCtl					_DeviceIOCtl__3VDKFUiPvPc
#endif
	 
#ifdef __ECC__
#define	 VDK_CreateDeviceFlag					CreateDeviceFlag__3VDKFv
#else
#define	_VDK_CreateDeviceFlag					_CreateDeviceFlag__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_DestroyDeviceFlag					DestroyDeviceFlag__3VDKF12DeviceFlagID
#else
#define	_VDK_DestroyDeviceFlag					_DestroyDeviceFlag__3VDKF12DeviceFlagID
#endif
#ifdef __ECC__
#define	 VDK_PendDeviceFlag					PendDeviceFlag__3VDKF12DeviceFlagIDUi
#else
#define	_VDK_PendDeviceFlag					_PendDeviceFlag__3VDKF12DeviceFlagIDUi
#endif
#ifdef __ECC__
#define	 VDK_PostDeviceFlag					PostDeviceFlag__3VDKF12DeviceFlagID
#else
#define	_VDK_PostDeviceFlag					_PostDeviceFlag__3VDKF12DeviceFlagID
#endif
		 
#ifdef __ECC__
#define	 VDK_GetThreadStackUsage				GetThreadStackUsage__3VDKF8ThreadID
#else
#define	_VDK_GetThreadStackUsage				_GetThreadStackUsage__3VDKF8ThreadID
#endif
#ifdef __ECC__
#define	 VDK_InstrumentStack					InstrumentStack__3VDKFv
#else
#define	_VDK_InstrumentStack					_InstrumentStack__3VDKFv
#endif
	 
#ifdef __ECC__
#define	 VDK_GetInterruptMask					GetInterruptMask__3VDKFv
#else
#define	_VDK_GetInterruptMask					_GetInterruptMask__3VDKFv
#endif
#ifdef __ECC__
#define	 VDK_SetInterruptMaskBits				SetInterruptMaskBits__3VDKFUi
#else
#define	_VDK_SetInterruptMaskBits				_SetInterruptMaskBits__3VDKFUi
#endif
#ifdef __ECC__
#define	 VDK_ClearInterruptMaskBits				ClearInterruptMaskBits__3VDKFUi
#else
#define	_VDK_ClearInterruptMaskBits				_ClearInterruptMaskBits__3VDKFUi
#endif
#ifdef __ECC__
#define	 VDK_GetInterruptMaskEx					GetInterruptMaskEx__3VDKFRUiT1
#else
#define	_VDK_GetInterruptMaskEx					_GetInterruptMaskEx__3VDKFRUiT1
#endif
#ifdef __ECC__
#define	 VDK_SetInterruptMaskBitsEx				SetInterruptMaskBitsEx__3VDKFUiT1
#else
#define	_VDK_SetInterruptMaskBitsEx				_SetInterruptMaskBits_Ex_3VDKFUiT1
#endif
#ifdef __ECC__
#define	 VDK_ClearInterruptMaskBitsEx				ClearInterruptMaskBitsEx__3VDKFUiT1
#else
#define	_VDK_ClearInterruptMaskBitsEx				_ClearInterruptMaskBitsEx__3VDKFUiT1
#endif
	 
#ifdef __ECC__
#define	 VDK_CreatePool						CreatePool__3VDKFUiT1b
#else
#define	_VDK_CreatePool						_CreatePool__3VDKFUiT1b
#endif
#ifdef __ECC__
#define	 VDK_CreatePoolEx					CreatePoolEx__3VDKFUiT1bi
#else
#define	_VDK_CreatePoolEx					_CreatePoolEx__3VDKFUiT1bi
#endif
#ifdef __ECC__
#define	 VDK_DestroyPool					DestroyPool__3VDKF6PoolID
#else
#define	_VDK_DestroyPool					_DestroyPool__3VDKF6PoolID
#endif
#ifdef __ECC__
#define	 VDK_MallocBlock					MallocBlock__3VDKF6PoolID
#else
#define	_VDK_MallocBlock					_MallocBlock__3VDKF6PoolID
#endif
#ifdef __ECC__
#define	 VDK_FreeBlock						FreeBlock__3VDKF6PoolIDPv
#else
#define	_VDK_FreeBlock						_FreeBlock__3VDKF6PoolIDPv
#endif
#ifdef __ECC__
#define	 VDK_LocateAndFreeBlock			 		LocateAndFreeBlock__3VDKFPv
#else
#define	_VDK_LocateAndFreeBlock					_LocateAndFreeBlock__3VDKFPv
#endif
#ifdef __ECC__
#define	 VDK_GetNumFreeBlocks					GetNumFreeBlocks__3VDKF6PoolID
#else
#define	_VDK_GetNumFreeBlocks					_GetNumFreeBlocks__3VDKF6PoolID
#endif
#ifdef __ECC__
#define	 VDK_GetNumAllocatedBlocks				GetNumAllocatedBlocks__3VDKF6PoolID
#else
#define	_VDK_GetNumAllocatedBlocks				_GetNumAllocatedBlocks__3VDKF6PoolID
#endif
 
#ifdef __ECC__
#define	VDK_AllocateThreadSlot					AllocateThreadSlot__3VDKFPi
#else
#define	_VDK_AllocateThreadSlot					_AllocateThreadSlot__3VDKFPi
#endif
#ifdef __ECC__
#define	VDK_AllocateThreadSlotEx				AllocateThreadSlotEx__3VDKFPiPFPv_v
#else
#define	_VDK_AllocateThreadSlotEx				_AllocateThreadSlotEx__3VDKFPiPFPv_v
#endif
#ifdef __ECC__
#define	VDK_FreeThreadSlot					FreeThreadSlot__3VDKFi
#else
#define	_VDK_FreeThreadSlot					_FreeThreadSlot__3VDKFi
#endif
#ifdef __ECC__
#define	VDK_GetThreadSlotValue					GetThreadSlotValue__3VDKFi
#else
#define	_VDK_GetThreadSlotValue					_GetThreadSlotValue__3VDKFi
#endif
#ifdef __ECC__
#define	VDK_SetThreadSlotValue					SetThreadSlotValue__3VDKFiPv
#else
#define	_VDK_SetThreadSlotValue					_SetThreadSlotValue__3VDKFiPv
#endif
	 
#ifdef __ECC__
#define	VDK_CreateMessage					CreateMessage__3VDKFiUiPv
#else
#define	_VDK_CreateMessage					_CreateMessage__3VDKFiUiPv
#endif
#ifdef __ECC__
#define	VDK_DestroyMessage					DestroyMessage__3VDKF9MessageID
#else
#define	_VDK_DestroyMessage					_DestroyMessage__3VDKF9MessageID
#endif
#ifdef __ECC__
#define	VDK_DestroyMessageAndFreePayload		DestroyMessageAndFreePayload__3VDKF9MessageID
#else
#define	_VDK_DestroyMessageAndFreePayload		_DestroyMessageAndFreePayload__3VDKF9MessageID
#endif
#ifdef __ECC__
#define	VDK_FreeMessagePayload					FreeMessagePayload__3VDKF9MessageID
#else
#define	_VDK_FreeMessagePayload					_FreeMessagePayload__3VDKF9MessageID
#endif
#ifdef __ECC__
#define	VDK_PostMessage						PostMessage__3VDKF8ThreadID9MessageIDQ2_3VDK10MsgChannel
#else
#define	_VDK_PostMessage					_PostMessage__3VDKF8ThreadID9MessageIDQ2_3VDK10MsgChannel
#endif
#ifdef __ECC__
#define	VDK_PendMessage						PendMessage__3VDKFUiT1
#else
#define	_VDK_PendMessage					_PendMessage__3VDKFUiT1
#endif
#ifdef __ECC__
#define	VDK_MessageAvailable					MessageAvailable__3VDKFUi
#else
#define	_VDK_MessageAvailable					_MessageAvailable__3VDKFUi
#endif
#ifdef __ECC__
#define	VDK_GetMessagePayload					GetMessagePayload__3VDKF9MessageIDPiPUiPPv
#else
#define	_VDK_GetMessagePayload					_GetMessagePayload__3VDKF9MessageIDPiPUiPPv
#endif
#ifdef __ECC__
#define VDK_SetMessagePayload                           	SetMessagePayload__3VDKF9MessageIDiUiPv
#else
#define _VDK_SetMessagePayload                                  _SetMessagePayload__3VDKF9MessageIDiUiPv
#endif
#ifdef __ECC__
#define VDK_GetMessageReceiveInfo                               GetMessageReceiveInfo__3VDKF9MessageIDPQ2_3VDK10MsgChannelP8ThreadID
#else
#define _VDK_GetMessageReceiveInfo                              _GetMessageReceiveInfo__3VDKF9MessageIDPQ2_3VDK10MsgChannelP8ThreadID
#endif
#ifdef __ECC__
#define VDK_GetMessageDetails                               GetMessageDetails__3VDKF9MessageIDPQ2_3VDK14MessageDetailsPQ2_3VDK14PayloadDetails
#else
#define _VDK_GetMessageDetails                              _GetMessageDetails__3VDKF9MessageIDPQ2_3VDK14MessageDetailsPQ2_3VDK14PayloadDetails
#endif
#ifdef __ECC__
#define	VDK_ForwardMessage					ForwardMessage__3VDKF8ThreadID9MessageIDQ2_3VDK10MsgChannelT1
#else
#define	_VDK_ForwardMessage					_ForwardMessage__3VDKF8ThreadID9MessageIDQ2_3VDK10MsgChannelT1
#endif
#ifdef __ECC__
#define	VDK_InstallMessageControlSemaphore						InstallMessageControlSemaphore__3VDKF11SemaphoreID
#else
#define	_VDK_InstallMessageControlSemaphore						_InstallMessageControlSemaphore__3VDKF11SemaphoreID
#endif
#ifdef __ECC__
#define	VDK_GetTickPeriod					GetTickPeriod__3VDKFv
#else
#define	_VDK_GetTickPeriod					_GetTickPeriod__3VDKFv
#endif
#ifdef __ECC__
#define	VDK_SetTickPeriod					SetTickPeriod__3VDKFf
#else
#define	_VDK_SetTickPeriod					_SetTickPeriod__3VDKFf
#endif
#ifdef __ECC__
#define	VDK_GetClockFrequency					GetClockFrequency__3VDKFv
#else
#define	_VDK_GetClockFrequency					_GetClockFrequency__3VDKFv
#endif
#ifdef __ECC__
#define	VDK_SetClockFrequency					SetClockFrequency__3VDKFUi
#else
#define	_VDK_SetClockFrequency					_SetClockFrequency__3VDKFUi
#endif
#ifdef __ECC__
#define VDK_GetHeapIndex                                        GetHeapIndex__3VDKF6HeapID
#else
#define _VDK_GetHeapIndex                                       _GetHeapIndex__3VDKF6HeapID
#endif
#endif  
#endif  
 
#ifdef __ECC__
 
#ifndef VDK_API_H_
#define VDK_API_H_
#include <limits.h>
 
#ifndef VDK_BITFIELD_H_
#define VDK_BITFIELD_H_
#include <limits.h>
#ifdef __cplusplus
namespace VDK
{
	
    class Bitfield {				   
    public:
        enum { kNoneSet = -1 };
         
        Bitfield(unsigned int inValue = 0)
            { m_Value = inValue; }
    
         
        inline void         SetBit( const unsigned int inPosition )
                                { m_Value |= (1 << inPosition); }
            
         
        void                ClearBit( const unsigned int inPosition )
                                { m_Value &= ~(1 << inPosition); }
    
         
        bool                IsBitSet( const unsigned int inPosition ) const
                                { return ((m_Value & (1 << inPosition)) != 0); }
    
         
        bool                IsBitClear( const unsigned int inPosition ) const
                                { return !IsBitSet(inPosition); }
    
         
        inline int			FindFirstSet() const
                                {
									int ret_val, in_val = m_Value;
									asm("%0 = LEFTZ %1;"	
											 : "=d" (ret_val) : "d" (in_val));




									return (31 - ret_val);
                                }
#define BITFIELD_FINDFIRSTSET(BIT_FIELD,RESULT) \
	{ \
	   int ret_val;\
	   asm("%0 = LEFTZ %1;": "=d" (ret_val) : "d" (BIT_FIELD.m_Value));\
	   RESULT = (31 - ret_val);\
	}
	
    
         
        VDK::Bitfield&       operator=(const unsigned int inValue)
                                {
                                    m_Value = inValue;
                                    return *this;
                                }
         
        VDK::Bitfield        operator~()
                                {
                                    VDK::Bitfield    ret_val;
                                    ret_val.m_Value = ~m_Value;
                                    return ret_val;
                                }
    
		 
		VDK::Bitfield&     operator|=(const unsigned int inValue)
								{
									m_Value |= inValue;
									return *this;
	
								}
		 
		VDK::Bitfield&     operator|=(const VDK::Bitfield &inBitField)
								{
									m_Value |= inBitField.m_Value;
									return *this;
	
								}
    
		 
		VDK::Bitfield&     operator&=(const unsigned int inValue)
								{
									m_Value &= inValue;
									return *this;
	
								}
		 
		VDK::Bitfield&     operator&=(const VDK::Bitfield &inBitField)
								{
									m_Value &= inBitField.m_Value;
									return *this;
	
								}
		 
		VDK::Bitfield&     operator^=(const unsigned int inValue)
								{
									m_Value ^= inValue;
									return *this;
	
								}
		 
		VDK::Bitfield&     operator^=(const VDK::Bitfield &inBitField)
								{
									m_Value ^= inBitField.m_Value;
									return *this;
	
								}
	    
		operator unsigned int()
		{
			return m_Value;
		}
    
        unsigned int    m_Value;
    }; 
} 
#else
typedef unsigned int    VDK_Bitfield;
#endif  
#endif  
 

 
#ifdef __cplusplus
#define NAMESPACE_(X_)	    VDK::X_
#define NAMESPACE_DECL_(X_)	X_
#else
#define NAMESPACE_(X_)	    VDK_ ## X_
#define NAMESPACE_DECL_(X_)	VDK_ ## X_
#endif  
#ifdef __cplusplus
namespace VDK
{
#endif  

 
#ifndef ProcessorSpecificTypes_H_
#define ProcessorSpecificTypes_H_

typedef unsigned int NAMESPACE_DECL_(IMASKStruct);
#define VDK_STACK_ALIGNMENT_ 1
#endif  
 
 	typedef enum ThreadType NAMESPACE_DECL_(ThreadType);
 	typedef enum ThreadID NAMESPACE_DECL_(ThreadID);
	typedef unsigned int NAMESPACE_DECL_(Ticks);
	typedef enum SemaphoreID NAMESPACE_DECL_(SemaphoreID);
	typedef enum PoolID NAMESPACE_DECL_(PoolID);
	typedef enum DeviceFlagID NAMESPACE_DECL_(DeviceFlagID);
	typedef enum IOTemplateID NAMESPACE_DECL_(IOTemplateID);
	typedef enum IOID NAMESPACE_DECL_(IOID);
    typedef unsigned int NAMESPACE_DECL_(DeviceDescriptor);
	typedef enum EventID NAMESPACE_DECL_(EventID);
	typedef enum EventBitID NAMESPACE_DECL_(EventBitID);
	typedef enum HeapID NAMESPACE_DECL_(HeapID);
	typedef enum MessageID NAMESPACE_DECL_(MessageID);
	typedef enum RoutingNodeID NAMESPACE_DECL_(RoutingNodeID);
	typedef enum MarshalledTypeID NAMESPACE_DECL_(MarshalledTypeID);
	#define INVALID_ID  -1
	typedef bool (*NAMESPACE_DECL_(BootFuncPointers) )( void); 
        
        bool InitBootThreads(void);
        bool InitBootSemaphores(void);
        bool InitBootMemoryPools(void);
        bool InitBootIOObjects(void);
        bool InitBootDeviceFlags(void);
        bool InitRoutingThreads(void);
	
	typedef enum
  	{
		NAMESPACE_DECL_(kReady) = 0,
		NAMESPACE_DECL_(kSemaphoreBlocked),
		NAMESPACE_DECL_(kEventBlocked),
        NAMESPACE_DECL_(kDeviceFlagBlocked),
		NAMESPACE_DECL_(kSemaphoreBlockedWithTimeout),
		NAMESPACE_DECL_(kEventBlockedWithTimeout),
        NAMESPACE_DECL_(kDeviceFlagBlockedWithTimeout),
		NAMESPACE_DECL_(kSleeping),
		NAMESPACE_DECL_(kMessageBlocked),
		NAMESPACE_DECL_(kMessageBlockedWithTimeout),
		NAMESPACE_DECL_(kUnknown)
	} NAMESPACE_DECL_(ThreadStatus);
	typedef enum
    {
		NAMESPACE_DECL_(kUnknownThreadType) = INT_MIN,
		NAMESPACE_DECL_(kUnknownThread),
		NAMESPACE_DECL_(kInvalidThread),
		NAMESPACE_DECL_(kThreadCreationFailure),
		NAMESPACE_DECL_(kUnknownSemaphore),
		NAMESPACE_DECL_(kUnknownEventBit),
		NAMESPACE_DECL_(kUnknownEvent),
		NAMESPACE_DECL_(kInvalidPriority),
		NAMESPACE_DECL_(kInvalidDelay),
		NAMESPACE_DECL_(kSemaphoreTimeout),
		NAMESPACE_DECL_(kEventTimeout),
        NAMESPACE_DECL_(kBlockInInvalidRegion),
		NAMESPACE_DECL_(kDbgPossibleBlockInRegion),
		NAMESPACE_DECL_(kInvalidPeriod),
		NAMESPACE_DECL_(kAlreadyPeriodic),
		NAMESPACE_DECL_(kNonperiodicSemaphore),
		NAMESPACE_DECL_(kDbgPopUnderflow),
        NAMESPACE_DECL_(kBadIOID),
        NAMESPACE_DECL_(kBadDeviceDescriptor),
        NAMESPACE_DECL_(kOpenFailure),
        NAMESPACE_DECL_(kCloseFailure),
        NAMESPACE_DECL_(kReadFailure),
        NAMESPACE_DECL_(kWriteFailure),
        NAMESPACE_DECL_(kIOCtlFailure),
        


        NAMESPACE_DECL_(kInvalidDeviceFlag),
        NAMESPACE_DECL_(kDeviceTimeout),
        NAMESPACE_DECL_(kDeviceFlagCreationFailure),
		
		NAMESPACE_DECL_(kMaxCountExceeded),
		NAMESPACE_DECL_(kSemaphoreCreationFailure),
		NAMESPACE_DECL_(kSemaphoreDestructionFailure),
		NAMESPACE_DECL_(kPoolCreationFailure),
		NAMESPACE_DECL_(kInvalidBlockPointer),
		NAMESPACE_DECL_(kInvalidPoolParms),
		NAMESPACE_DECL_(kInvalidPoolID),
		NAMESPACE_DECL_(kErrorPoolNotEmpty),
		NAMESPACE_DECL_(kErrorMallocBlock),
		NAMESPACE_DECL_(kMessageCreationFailure),
		NAMESPACE_DECL_(kInvalidMessageID),
		NAMESPACE_DECL_(kInvalidMessageOwner),
		NAMESPACE_DECL_(kInvalidMessageChannel),
		NAMESPACE_DECL_(kInvalidMessageRecipient),
        NAMESPACE_DECL_(kMessageTimeout),
        NAMESPACE_DECL_(kMessageInQueue),
        NAMESPACE_DECL_(kInvalidTimeout),
        NAMESPACE_DECL_(kInvalidTargetDSP),
		NAMESPACE_DECL_(kIOCreateFailure),  
	  NAMESPACE_DECL_(kHeapInitialisationFailure),
	  NAMESPACE_DECL_(kInvalidHeapID),
	  NAMESPACE_DECL_(kNewFailure),
	  NAMESPACE_DECL_(kInvalidMarshalledType),
		NAMESPACE_DECL_(kNoError) = 0,
        NAMESPACE_DECL_(kFirstUserError),
        NAMESPACE_DECL_(kLastUserError) = INT_MAX
    } NAMESPACE_DECL_(SystemError);
	typedef enum
    {
	  NAMESPACE_DECL_(kNoPanic)=0,
	  NAMESPACE_DECL_(kThreadError),
	  NAMESPACE_DECL_(kBootError)
    } NAMESPACE_DECL_(PanicCode);
 
#if (VDK_INSTRUMENTATION_LEVEL_>0)
	typedef enum
    {
		NAMESPACE_DECL_(kFromPopCriticalRegion),
		NAMESPACE_DECL_(kFromPopNestedCriticalRegions),
		NAMESPACE_DECL_(kFromPopUnscheduledRegion),
		NAMESPACE_DECL_(kFromPopNestedUnscheduledRegions)
    } NAMESPACE_DECL_(PopUnderflowError);
#endif
    typedef enum
    {
               
        NAMESPACE_DECL_(kThreadCreated) = INT_MIN,   
        NAMESPACE_DECL_(kThreadDestroyed),           
        NAMESPACE_DECL_(kSemaphorePosted),           
        NAMESPACE_DECL_(kSemaphorePended),           
        NAMESPACE_DECL_(kEventBitSet),               
        NAMESPACE_DECL_(kEventBitCleared),           
        NAMESPACE_DECL_(kEventPended),               
        NAMESPACE_DECL_(kDeviceFlagPended),          
        NAMESPACE_DECL_(kDeviceFlagPosted),          
        NAMESPACE_DECL_(kDeviceActivated),           
        NAMESPACE_DECL_(kThreadTimedOut),            
        NAMESPACE_DECL_(kThreadStatusChange),        
        NAMESPACE_DECL_(kThreadSwitched),            
        NAMESPACE_DECL_(kMaxStackUsed),				 
        NAMESPACE_DECL_(kPoolCreated),				 
        NAMESPACE_DECL_(kPoolDestroyed),			 
		NAMESPACE_DECL_(kDeviceFlagCreated),		 
		NAMESPACE_DECL_(kDeviceFlagDestroyed),		 
        NAMESPACE_DECL_(kMessagePosted),			 
        NAMESPACE_DECL_(kMessagePended),			 
        NAMESPACE_DECL_(kSemaphoreCreated),	    
        NAMESPACE_DECL_(kSemaphoreDestroyed),	    
        NAMESPACE_DECL_(kMessageCreated),	    	
        NAMESPACE_DECL_(kMessageDestroyed),	    	
        NAMESPACE_DECL_(kMessageTakenFromQueue),	


        NAMESPACE_DECL_(kUserEvent)=1   
    } NAMESPACE_DECL_(HistoryEnum);
	typedef struct NAMESPACE_DECL_(EventData)		 
	{
		bool			            matchAll;
		NAMESPACE_DECL_(Bitfield)	values;
		NAMESPACE_DECL_(Bitfield)	mask;
	} NAMESPACE_DECL_(EventData);
	
	
	typedef struct BootIOObjectInfo	
	{
		 NAMESPACE_(IOTemplateID) 	ioTemplateID;
		 NAMESPACE_(IOID)       ioDeviceID;
		 long                   instanceNum;
	}NAMESPACE_DECL_(BootIOObjectInfo); 
	
	
	typedef struct BootThreadInfo	
	{
		 NAMESPACE_(ThreadType) templateID;
		 long                   instanceNum;
	}NAMESPACE_DECL_(BootThreadInfo); 
	typedef enum 
	{
		NAMESPACE_DECL_(kUnknownFamily),
		NAMESPACE_DECL_(kSHARC),
		NAMESPACE_DECL_(k219X),
		NAMESPACE_DECL_(kTSXXX),
		NAMESPACE_DECL_(kBLACKFIN)
	} NAMESPACE_DECL_(DSP_Family);
	typedef enum 
	{
		NAMESPACE_DECL_(kUnknownProduct),
		NAMESPACE_DECL_(k21060),
		NAMESPACE_DECL_(k21061),
		NAMESPACE_DECL_(k21062),
		NAMESPACE_DECL_(k21065),
		NAMESPACE_DECL_(k21160),
		NAMESPACE_DECL_(k21161),
		NAMESPACE_DECL_(k21262),
		NAMESPACE_DECL_(k21266),
		NAMESPACE_DECL_(k21261),
		NAMESPACE_DECL_(k21267),
		NAMESPACE_DECL_(k21363),
		NAMESPACE_DECL_(k21364),
		NAMESPACE_DECL_(k21365),
		NAMESPACE_DECL_(k2191),
		NAMESPACE_DECL_(k2192),
		NAMESPACE_DECL_(k2195),
		NAMESPACE_DECL_(k2196),
		NAMESPACE_DECL_(kBF535),
		NAMESPACE_DECL_(kBF532),
		NAMESPACE_DECL_(kBF531),
		NAMESPACE_DECL_(kBF533),
		NAMESPACE_DECL_(kAD6532),
		NAMESPACE_DECL_(kBF561),
		NAMESPACE_DECL_(kTS101),
		NAMESPACE_DECL_(kTS201),
		NAMESPACE_DECL_(kTS202),
		NAMESPACE_DECL_(kTS203)
	} NAMESPACE_DECL_(DSP_Product);
	typedef struct NAMESPACE_DECL_(VersionStruct)		 
	{
		int								mAPIVersion;
		NAMESPACE_(DSP_Family)			mFamily;
		NAMESPACE_(DSP_Product)			mProduct;
		long							mBuildNumber;
	} NAMESPACE_DECL_(VersionStruct);
	
#define INT_BITS_ (sizeof(int) * CHAR_BIT)
	typedef enum
	{                               
		NAMESPACE_DECL_(kPriority1)    = INT_BITS_ - 2 ,
		NAMESPACE_DECL_(kPriority2)    = INT_BITS_ - 3 ,
		NAMESPACE_DECL_(kPriority3)    = INT_BITS_ - 4 ,
		NAMESPACE_DECL_(kPriority4)    = INT_BITS_ - 5 ,
		NAMESPACE_DECL_(kPriority5)    = INT_BITS_ - 6 ,
		NAMESPACE_DECL_(kPriority6)    = INT_BITS_ - 7 ,
		NAMESPACE_DECL_(kPriority7)    = INT_BITS_ - 8 ,
		NAMESPACE_DECL_(kPriority8)    = INT_BITS_ - 9 ,
		NAMESPACE_DECL_(kPriority9)    = INT_BITS_ - 10,
		NAMESPACE_DECL_(kPriority10)   = INT_BITS_ - 11,
		NAMESPACE_DECL_(kPriority11)   = INT_BITS_ - 12,
		NAMESPACE_DECL_(kPriority12)   = INT_BITS_ - 13,
		NAMESPACE_DECL_(kPriority13)   = INT_BITS_ - 14,
		NAMESPACE_DECL_(kPriority14)   = INT_BITS_ - 15
#if UINT_MAX > 65535U    
                            						   ,
		NAMESPACE_DECL_(kPriority15)   = INT_BITS_ - 16,
		NAMESPACE_DECL_(kPriority16)   = INT_BITS_ - 17,
		NAMESPACE_DECL_(kPriority17)   = INT_BITS_ - 18,
		NAMESPACE_DECL_(kPriority18)   = INT_BITS_ - 19,
		NAMESPACE_DECL_(kPriority19)   = INT_BITS_ - 20,
		NAMESPACE_DECL_(kPriority20)   = INT_BITS_ - 21,
		NAMESPACE_DECL_(kPriority21)   = INT_BITS_ - 22,
		NAMESPACE_DECL_(kPriority22)   = INT_BITS_ - 23,
		NAMESPACE_DECL_(kPriority23)   = INT_BITS_ - 24,
		NAMESPACE_DECL_(kPriority24)   = INT_BITS_ - 25,
		NAMESPACE_DECL_(kPriority25)   = INT_BITS_ - 26,
		NAMESPACE_DECL_(kPriority26)   = INT_BITS_ - 27,
		NAMESPACE_DECL_(kPriority27)   = INT_BITS_ - 28,
		NAMESPACE_DECL_(kPriority28)   = INT_BITS_ - 29,
		NAMESPACE_DECL_(kPriority29)   = INT_BITS_ - 30,
		NAMESPACE_DECL_(kPriority30)   = INT_BITS_ - 31
#endif
	} NAMESPACE_DECL_(Priority);
	typedef enum
	{									 
		NAMESPACE_DECL_(kMsgWaitForAll)= 1 << 15,
		NAMESPACE_DECL_(kMsgChannel1 ) = 1 << 14,
		NAMESPACE_DECL_(kMsgChannel2 ) = 1 << 13,
		NAMESPACE_DECL_(kMsgChannel3 ) = 1 << 12,
		NAMESPACE_DECL_(kMsgChannel4 ) = 1 << 11,
		NAMESPACE_DECL_(kMsgChannel5 ) = 1 << 10,
		NAMESPACE_DECL_(kMsgChannel6 ) = 1 << 9,
		NAMESPACE_DECL_(kMsgChannel7 ) = 1 << 8,
		NAMESPACE_DECL_(kMsgChannel8 ) = 1 << 7,
		NAMESPACE_DECL_(kMsgChannel9 ) = 1 << 6,
		NAMESPACE_DECL_(kMsgChannel10) = 1 << 5,
		NAMESPACE_DECL_(kMsgChannel11) = 1 << 4,
		NAMESPACE_DECL_(kMsgChannel12) = 1 << 3,
		NAMESPACE_DECL_(kMsgChannel13) = 1 << 2,
		NAMESPACE_DECL_(kMsgChannel14) = 1 << 1,
		NAMESPACE_DECL_(kMsgChannel15) = 1 << 0
	} NAMESPACE_DECL_(MsgChannel);	   
	static const int NAMESPACE_DECL_(kMinPriority) = 1;
	static const unsigned int NAMESPACE_DECL_(kMaxPriority) = NAMESPACE_DECL_(kPriority1);
	static const unsigned int NAMESPACE_DECL_(kNoTimeoutError) = (unsigned int)INT_MIN;
     
    void
    NAMESPACE_DECL_(PushCriticalRegion)( void );
     
    void
    NAMESPACE_DECL_(PopCriticalRegion)( void );
     
    void
    NAMESPACE_DECL_(PopNestedCriticalRegions)( void );
     
    void
    NAMESPACE_DECL_(PushUnscheduledRegion)( void );
     
    void
    NAMESPACE_DECL_(PopUnscheduledRegion)( void );
	 
  	void
	NAMESPACE_DECL_(PopNestedUnscheduledRegions)( void );
     
   	NAMESPACE_(ThreadID)
	NAMESPACE_DECL_(CreateThread)( NAMESPACE_(ThreadType) inType );
	 
	struct NAMESPACE_DECL_(ThreadTemplate);
	typedef struct NAMESPACE_DECL_(ThreadCreationBlock)
	{
		NAMESPACE_(ThreadType)	template_id;
		NAMESPACE_(ThreadID) 	thread_id;
		unsigned int            thread_stack_size;
		NAMESPACE_(Priority) 	thread_priority;
		void                    *user_data_ptr;
		struct NAMESPACE_(ThreadTemplate)	*pTemplate;
	} NAMESPACE_DECL_(ThreadCreationBlock);
   	NAMESPACE_(ThreadID)
	NAMESPACE_DECL_(CreateThreadEx)( NAMESPACE_(ThreadCreationBlock)* inBlock );
     
    void
    NAMESPACE_DECL_(DestroyThread)(NAMESPACE_(ThreadID) inThreadID, bool inDestroyNow );
	 
	void
	NAMESPACE_DECL_(FreeDestroyedThreads)( void );
     
    NAMESPACE_(ThreadID)
    NAMESPACE_DECL_(GetThreadID)( void );
     
    NAMESPACE_ (ThreadType)
    NAMESPACE_DECL_(GetThreadType)( const NAMESPACE_(ThreadID) inThreadID );
     
    NAMESPACE_(ThreadStatus)
    NAMESPACE_DECL_(GetThreadStatus)( const NAMESPACE_(ThreadID) inThreadID );	   
     
    void**
    NAMESPACE_DECL_(GetThreadHandle)( void );
    
        
	 
	NAMESPACE_(VersionStruct)    
    NAMESPACE_DECL_(GetVersion)( void );
	 
	void
	NAMESPACE_DECL_(LogHistoryEvent)(NAMESPACE_(HistoryEnum) inEnum, 
															int inValue);
    
     
    NAMESPACE_(Priority)
    NAMESPACE_DECL_(GetPriority)( const NAMESPACE_(ThreadID) inThreadID );
     
    void
    NAMESPACE_DECL_(SetPriority)( const NAMESPACE_(ThreadID) inThreadID,
                                  const NAMESPACE_(Priority) inPriority );
     
    void
    NAMESPACE_DECL_(ResetPriority)( const NAMESPACE_(ThreadID) inThreadID );
     
    void
    NAMESPACE_DECL_(Yield)( void );
     
    void
    NAMESPACE_DECL_(Sleep)( NAMESPACE_(Ticks) inSleepTicks );
 
 
 
	 
  	NAMESPACE_(Ticks)
	NAMESPACE_DECL_(GetUptime)( void );
	 
    void
    NAMESPACE_DECL_(SetClockFrequency)( unsigned int );
	 
    unsigned int
    NAMESPACE_DECL_(GetClockFrequency)( void );
	 
    void
    NAMESPACE_DECL_(SetTickPeriod)( float);
	 
    float
    NAMESPACE_DECL_(GetTickPeriod)( void );
 
 
 
    typedef enum NAMESPACE_DECL_(DispatchID)
    {
        NAMESPACE_DECL_(kIO_Init),
        NAMESPACE_DECL_(kIO_Activate),
        NAMESPACE_DECL_(kIO_Open),
        NAMESPACE_DECL_(kIO_Close),
        NAMESPACE_DECL_(kIO_SyncRead),
        NAMESPACE_DECL_(kIO_SyncWrite),
        NAMESPACE_DECL_(kIO_IOCtl)
    }NAMESPACE_DECL_(DispatchID);
    typedef union NAMESPACE_DECL_(DispatchUnion)		 
    {
        struct
        {
            void        **dataH;
            char        *flags;      
        } OpenClose_t;
        struct
        {
            void                **dataH;
            NAMESPACE_(Ticks)   timeout;
            unsigned int        dataSize;
            char                *data;
        } ReadWrite_t;
        struct
        {
            void        **dataH;
            void        *command;
            char        *parameters;
        } IOCtl_t;
		struct
		{
			void        *pInitInfo;
		} Init_t;
    } NAMESPACE_DECL_(DispatchUnion);
     
    NAMESPACE_(DeviceDescriptor)
    NAMESPACE_DECL_(OpenDevice)( NAMESPACE_(IOID)	inIDNum,
                                 			char        *inFlags );
     
    void
    NAMESPACE_DECL_(CloseDevice)( NAMESPACE_(DeviceDescriptor)    inDD );
     
    unsigned int
    NAMESPACE_DECL_(SyncRead)(  NAMESPACE_(DeviceDescriptor)    inDD,
                                char                            *outBuffer,
                                const unsigned int              inSize,
                                NAMESPACE_(Ticks)               inTimeout   );
     
    unsigned int
    NAMESPACE_DECL_(SyncWrite)( NAMESPACE_(DeviceDescriptor)    inDD,
                                char                            *inBuffer,
                                const unsigned int              inSize,
                                NAMESPACE_(Ticks)               inTimeout   );
     
    int
    NAMESPACE_DECL_(DeviceIOCtl)(   NAMESPACE_(DeviceDescriptor)    inDD,
                                    void                            *inCommand,
                                    char                            *inParameters );
	 
	NAMESPACE_(DeviceFlagID)
	NAMESPACE_DECL_(CreateDeviceFlag)(void);
	  
	void
	NAMESPACE_DECL_(DestroyDeviceFlag)(NAMESPACE_(DeviceFlagID));
     
    bool
    NAMESPACE_DECL_(PendDeviceFlag)(    NAMESPACE_(DeviceFlagID)	inFlag,
                                        NAMESPACE_(Ticks)   inTimeout );
     
    void
    NAMESPACE_DECL_(PostDeviceFlag)(    NAMESPACE_(DeviceFlagID) 	inFlag );
	
 
     
	NAMESPACE_(MessageID)
	NAMESPACE_DECL_(CreateMessage)( int inPayloadType,
									unsigned int inPayloadSize,
									void *inPayloadAddr);
     
	void 
	NAMESPACE_DECL_(DestroyMessage)(NAMESPACE_(MessageID) inID);
     
	void 
	NAMESPACE_DECL_(DestroyMessageAndFreePayload)(NAMESPACE_(MessageID) inID);
     
	void
	NAMESPACE_DECL_(FreeMessagePayload)(NAMESPACE_(MessageID) inID);
     
	void
	NAMESPACE_DECL_(PostMessage)(NAMESPACE_(ThreadID) inRecipient,
									NAMESPACE_(MessageID) inMessageID,
									NAMESPACE_(MsgChannel) inChannel);
     
	void
	NAMESPACE_DECL_(ForwardMessage)(NAMESPACE_(ThreadID) inRecipient,
									NAMESPACE_(MessageID) inMessageID,
									NAMESPACE_(MsgChannel) inChannel,
									NAMESPACE_(ThreadID) inPseudoSender);
     
	NAMESPACE_(MessageID)
	NAMESPACE_DECL_(PendMessage)(unsigned int inMsgChannelMask,
									NAMESPACE_(Ticks) inTimeout);
     
	bool
	NAMESPACE_DECL_(MessageAvailable)(unsigned int inMsgPriorityMask);
	void
	NAMESPACE_DECL_(GetMessagePayload)(NAMESPACE_(MessageID) inMessageID,
									   int *pOutPayloadType,
									   unsigned int *pOutPayloadSize,
									   void **ppOutPayloadAddr);
	void 
	NAMESPACE_DECL_(SetMessagePayload)(NAMESPACE_(MessageID) inMessageID, 
									   int inPayloadType,
									   unsigned int inPayloadSize,
									   void *inPayloadAddr);
	void
	NAMESPACE_DECL_(GetMessageReceiveInfo)(NAMESPACE_(MessageID)  inMessageID,
										   NAMESPACE_(MsgChannel) *pOutChannel,
										   NAMESPACE_(ThreadID)   *pOutSender);
	
	typedef struct NAMESPACE_DECL_(PayloadDetails)
	{
		int type;
		unsigned int size;
		void *addr;
	} NAMESPACE_DECL_(PayloadDetails);
	typedef struct NAMESPACE_DECL_(MessageDetails)
	{
		NAMESPACE_(MsgChannel) channel;
		NAMESPACE_(ThreadID)   sender;
		NAMESPACE_(ThreadID)   target;
	} NAMESPACE_DECL_(MessageDetails);
	
	typedef enum NAMESPACE_DECL_(MarshallingCode)
	{
		TRANSMIT_AND_RELEASE,
		ALLOCATE_AND_RECEIVE,
		ALLOCATE,
		RELEASE
	} NAMESPACE_DECL_(MarshallingCode);
	struct NAMESPACE_DECL_(IOAbstractBase);
	struct NAMESPACE_DECL_(DeviceControlBlock);
	enum NAMESPACE_DECL_(DispatchID);
	union NAMESPACE_DECL_(DispatchUnion);
	typedef void* (*NAMESPACE_DECL_(PFDispatchFunction))(struct NAMESPACE_(IOAbstractBase) *pThis,
														 enum NAMESPACE_(DispatchID) inCode,
														 union NAMESPACE_(DispatchUnion) *inUnion);
	typedef struct NAMESPACE_DECL_(DeviceInfoBlock)
	{
		NAMESPACE_(DeviceDescriptor) dd;
		NAMESPACE_(PFDispatchFunction) pfDispatchFunction;
		struct NAMESPACE_(IOAbstractBase) *pDevObj;
		struct NAMESPACE_(DeviceControlBlock) *pDcb;
	} NAMESPACE_DECL_(DeviceInfoBlock);
	typedef struct NAMESPACE_DECL_(MsgWireFormat)
	{
		unsigned int header;
		NAMESPACE_(PayloadDetails) payload;
	} NAMESPACE_DECL_(MsgWireFormat);
	typedef int (*NAMESPACE_DECL_(PFMarshaller))(NAMESPACE_(MarshallingCode) code,
								 NAMESPACE_(MsgWireFormat) *inOutMsgPacket,
								 NAMESPACE_(DeviceInfoBlock) *pDev,
								 unsigned int area,
								 NAMESPACE_(Ticks) timeout);
					 
	typedef struct NAMESPACE_DECL_(MarshallingEntry)
	{
		NAMESPACE_(PFMarshaller) pfMarshaller;
		unsigned int area;
	} NAMESPACE_DECL_(MarshallingEntry);
	typedef enum NAMESPACE_DECL_(RoutingDirection)
	{
		kINCOMING,
		kOUTGOING
	} NAMESPACE_DECL_(RoutingDirection);
	typedef struct NAMESPACE_DECL_(MsgThreadEntry)
	{
		NAMESPACE_(ThreadID) threadId;
		NAMESPACE_(IOID) device;
		char *psDevArg;
		NAMESPACE_(RoutingDirection) direction;
		NAMESPACE_(Priority)					priority;
		unsigned int				stackSize;

#ifndef  __ADSP219X__

#ifndef __ADSPBLACKFIN__ 

		NAMESPACE_(HeapID)				context1Heap;
#endif
		NAMESPACE_(HeapID)				stack1Heap;
#if __ADSPTS__ 
		NAMESPACE_(HeapID)				context2Heap;
		NAMESPACE_(HeapID)				stack2Heap;
#endif
		NAMESPACE_(HeapID) 				threadStructHeap;
#endif 
	} NAMESPACE_DECL_(MsgThreadEntry);
#define MARSHALLINGINDEX(x) (-(x) - 1)
#define ISMARSHALLEDTYPE(x) ((x) < 0)
	struct NAMESPACE_DECL_(IOAbstractBase);
	enum NAMESPACE_DECL_(DispatchID);
	union NAMESPACE_DECL_(DispatchUnion);
	void
	NAMESPACE_DECL_(GetMessageDetails)(NAMESPACE_(MessageID)  inMessageID,
									   NAMESPACE_(MessageDetails) *pOutMessageDetails,
									   NAMESPACE_(PayloadDetails) *pOutPayloadDetails);
	int
	NAMESPACE_DECL_(PoolMarshaller) (NAMESPACE_(MarshallingCode) code,
									 NAMESPACE_(MsgWireFormat) *pMsgPacket,
									 NAMESPACE_(DeviceInfoBlock) *pDev,
									 unsigned int area,
									 NAMESPACE_(Ticks) timeout);
	int
	NAMESPACE_DECL_(EmptyPoolMarshaller) (NAMESPACE_(MarshallingCode) code,
										  NAMESPACE_(MsgWireFormat) *pMsgPacket,
										  NAMESPACE_(DeviceInfoBlock) *pDev,
										  unsigned int area,
										  NAMESPACE_(Ticks) timeout);
	int
	NAMESPACE_DECL_(HeapMarshaller) (NAMESPACE_(MarshallingCode) code,
									 NAMESPACE_(MsgWireFormat) *pMsgPacket,
									 NAMESPACE_(DeviceInfoBlock) *pDev,
									 unsigned int heapID,
									 NAMESPACE_(Ticks) timeout);
	int
	NAMESPACE_DECL_(EmptyHeapMarshaller) (NAMESPACE_(MarshallingCode) code,
										  NAMESPACE_(MsgWireFormat) *pMsgPacket,
										  NAMESPACE_(DeviceInfoBlock) *pDev,
										  unsigned int heapID,
										  NAMESPACE_(Ticks) timeout);
#if defined(__ADSPTS__) || defined(__2106x__) || defined(__2116x__)
	int
	NAMESPACE_DECL_(ClusterBusMarshaller) (NAMESPACE_(MarshallingCode) code,
										   NAMESPACE_(MsgWireFormat) *pMsgPacket,
										   NAMESPACE_(DeviceInfoBlock) *pDev,
										   unsigned int heapID,
										   NAMESPACE_(Ticks) timeout);
#endif
	void
	NAMESPACE_DECL_(InstallMessageControlSemaphore)(NAMESPACE_(SemaphoreID) inSemaphore);
#ifndef _ADSP219X__

	unsigned int
	NAMESPACE_DECL_(GetHeapIndex)(NAMESPACE_(HeapID));
#endif
 
    NAMESPACE_(SemaphoreID)
    NAMESPACE_DECL_(CreateSemaphore)( unsigned int inInitialValue , 
								      unsigned int inMaxCount , 
								      NAMESPACE_(Ticks) inInitialDelay ,
								      NAMESPACE_(Ticks) inPeriod );
    void
    NAMESPACE_DECL_(DestroySemaphore)( const NAMESPACE_(SemaphoreID) inSemaphoreID);
     
    bool
    NAMESPACE_DECL_(PendSemaphore)( NAMESPACE_(SemaphoreID) inSemaphoreID,
                                    NAMESPACE_(Ticks) inTimeout );
     
    unsigned int
    NAMESPACE_DECL_(GetSemaphoreValue)( NAMESPACE_(SemaphoreID) inSemaphoreID ); 
     
    void
    NAMESPACE_DECL_(PostSemaphore)( NAMESPACE_(SemaphoreID) inSemID );
	 
    void
	NAMESPACE_DECL_(MakePeriodic)( NAMESPACE_(SemaphoreID) inSemID,
	                               NAMESPACE_(Ticks) inDelay,
	                               NAMESPACE_(Ticks) inPeriod );
	 
    void
	NAMESPACE_DECL_(RemovePeriodic)( NAMESPACE_(SemaphoreID) inSemID ); 
 
     
    void
    NAMESPACE_DECL_(SetEventBit)( NAMESPACE_(EventBitID) inEventBitID );
     
    void
    NAMESPACE_DECL_(ClearEventBit)( NAMESPACE_(EventBitID) inEventBitID ); 
     
    bool
    NAMESPACE_DECL_(GetEventBitValue)( NAMESPACE_(EventBitID) inEventBitID );
     
    bool
    NAMESPACE_DECL_(PendEvent)( NAMESPACE_(EventID) inEventID,
                                const NAMESPACE_(Ticks) inTimeout );
     
    bool
    NAMESPACE_DECL_(GetEventValue)( NAMESPACE_(EventID) inEventID );
     
    NAMESPACE_(EventData)
    NAMESPACE_DECL_(GetEventData)( NAMESPACE_(EventID) inEventID );
     
    void
    NAMESPACE_DECL_(LoadEvent)( NAMESPACE_(EventID) inEventID,
                                const NAMESPACE_(EventData) inEventData );
 
     
    int
    NAMESPACE_DECL_(DispatchThreadError)( NAMESPACE_(SystemError) inErrorID, const int inErrorValue );
     
    void
    NAMESPACE_DECL_(SetThreadError)( NAMESPACE_(SystemError) inErrorID, const int inErrorValue );
     
    void
    NAMESPACE_DECL_(ClearThreadError)( void );
     
    NAMESPACE_(SystemError)
    NAMESPACE_DECL_(GetLastThreadError)( void );
     
    int
    NAMESPACE_DECL_(GetLastThreadErrorValue)( void );
 
    
   NAMESPACE_(IMASKStruct)
   NAMESPACE_DECL_(GetInterruptMask)( void );
#if defined(__2116x__) || defined(__2126x__) || defined(__2136x__)
  void
  NAMESPACE_DECL_(GetInterruptMaskEx) (NAMESPACE_(IMASKStruct)* outValue1, NAMESPACE_(IMASKStruct)* outValue2);
#endif
    
   void
   NAMESPACE_DECL_(SetInterruptMaskBits)( const NAMESPACE_(IMASKStruct) inValue );
#if defined(__2116x__) || defined(__2126x__) || defined(__2136x__)
   void
   NAMESPACE_DECL_(SetInterruptMaskBitsEx)( const NAMESPACE_(IMASKStruct) inValue1, const NAMESPACE_(IMASKStruct) inValue2 );
#endif
    
   void
   NAMESPACE_DECL_(ClearInterruptMaskBits)( const NAMESPACE_(IMASKStruct) inValue );
#if defined(__2116x__) || defined(__2126x__) || defined(__2136x__)
   void
   NAMESPACE_DECL_(ClearInterruptMaskBitsEx)( const NAMESPACE_(IMASKStruct) inValue1, const NAMESPACE_(IMASKStruct) inValue2 );
#endif
    
	NAMESPACE_(PoolID)  
	NAMESPACE_DECL_(CreatePool) (const unsigned int inBlockSz,const unsigned int inNumBlocks,const bool inLazyCreate);
    
	NAMESPACE_(PoolID)  
	NAMESPACE_DECL_(CreatePoolEx) (const unsigned int inBlockSz,const unsigned int inNumBlocks,const bool inLazyCreate,int inWhichPool);
	 
	void
    NAMESPACE_DECL_(DestroyPool) (const NAMESPACE_(PoolID) inPoolID);	
	 
	void *
	NAMESPACE_DECL_(MallocBlock) (const NAMESPACE_(PoolID) inPoolID);
	
	 
	void
	NAMESPACE_DECL_(FreeBlock) (const NAMESPACE_(PoolID) inPoolID, void* inBlkPtr);
	 
	void
	NAMESPACE_DECL_(LocateAndFreeBlock) (void *inBlkPtr);
	 
	unsigned int
	NAMESPACE_DECL_(GetNumFreeBlocks) (const NAMESPACE_(PoolID) inPoolID);
	
	 
	unsigned int
	NAMESPACE_DECL_(GetNumAllocatedBlocks) (const NAMESPACE_(PoolID) inPoolID);
	unsigned int 
	NAMESPACE_DECL_(GetThreadStackUsage) (const NAMESPACE_(ThreadID) inThreadID);
	void
	NAMESPACE_DECL_(InstrumentStack) (void);
	 
#ifdef __cplusplus
	static const int kTLSUnallocated = INT_MIN;
#else
	#define VDK_kTLSUnallocated INT_MIN
#endif
	bool
	NAMESPACE_DECL_(AllocateThreadSlot) (int *ioSlotNum);
	bool
	NAMESPACE_DECL_(AllocateThreadSlotEx) (int *ioSlotNum, void (*pfCleanup)(void *));
	bool
	NAMESPACE_DECL_(SetThreadSlotValue) (int inSlotNum, void *inValue);
	void*
	NAMESPACE_DECL_(GetThreadSlotValue) (int inSlotNum);
	bool
	NAMESPACE_DECL_(FreeThreadSlot) (int inSlotNum);
#ifdef __cplusplus
}	
#endif  
 
#undef NAMESPACE_
#undef NAMESPACE_DECL_
#endif 
 
#else
 
#ifndef VDK_ISR_API_H_
#define VDK_ISR_API_H_
#if defined(__ADSP21065L__)
#include <def21065l.h>
#elif defined (__ADSP21261__)
#include <def21261.h>
#elif defined (__ADSP21262__)
#include <def21262.h>
#elif defined (__ADSP21266__)
#include <def21266.h>
#elif defined (__ADSP21267__)
#include <def21267.h>
#elif defined (__ADSP21363__)
#include <def21363.h>
#elif defined (__ADSP21364__)
#include <def21364.h>
#elif defined (__ADSP21365__)
#include <def21365.h>
#elif defined (__ADSP21160__)
#include <def21160.h>
#elif defined (__ADSP21161__)
#include <def21161.h>
#elif defined (__ADSP21061__)
#include <def21061.h>
#elif defined (__ADSP21062__)
#include <def21062.h>
#else
#include <def21060.h>
#endif
 
 
.extern _g_CurrentThreadPtr__3VDK;
 
 
 
#define VDK_ISR_COMMON_(func_,item_)                \
.SECTION/dm seg_dmda;                               \
.var _ISR_SAVE_PCTOP__3VDK?;                        \
.var _ISR_SAVE_R0__3VDK?;                           \
.var _ISR_SAVE_R1__3VDK?;                           \
.PREVIOUS;                                          \
    DM(_ISR_SAVE_PCTOP__3VDK?) = PCSTK;             \
    POP PCSTK;                                      \
    DM(_ISR_SAVE_R1__3VDK?) = R1;                   \
    CALL func_(DB);                                 \
    DM(_ISR_SAVE_R0__3VDK?) = R0;                   \
    R0 = item_;                                     \
    R0 = DM(_ISR_SAVE_R0__3VDK?);                   \
    R1 = DM(_ISR_SAVE_R1__3VDK?);                   \
    PUSH PCSTK;                                     \
    PCSTK = DM(_ISR_SAVE_PCTOP__3VDK?);
 
 
#define VDK_ISR_POST_SEMAPHORE_(semaphore_num_) \
.extern _ISR_POST_SEMAPHORE_code__3VDK;         \
    VDK_ISR_COMMON_(_ISR_POST_SEMAPHORE_code__3VDK, semaphore_num_)
 
#define VDK_ISR_SET_EVENTBIT_(eventbit_num_)    \
.extern _ISR_SET_EVENTBIT_code__3VDK;           \
    VDK_ISR_COMMON_(_ISR_SET_EVENTBIT_code__3VDK, eventbit_num_)
 
#define VDK_ISR_CLEAR_EVENTBIT_(eventbit_num_)  \
.extern _ISR_CLEAR_EVENTBIT_code__3VDK;         \
    VDK_ISR_COMMON_(_ISR_CLEAR_EVENTBIT_code__3VDK, eventbit_num_)
 
#define VDK_ISR_ACTIVATE_DEVICE_(dev_num_)      \
.extern _VDK_ACTIVATE_DEVICE_code__3VDK;        \
    VDK_ISR_COMMON_(_VDK_ACTIVATE_DEVICE_code__3VDK, dev_num_)
 
 
#if VDK_INSTRUMENTATION_LEVEL_ == 2

#define VDK_ISR_LOG_HISTORY_(enum_, value_, threadID_)  \
.SECTION/dm seg_dmda;                                   \
.var _HISTORY_SAVE_PCTOP__3VDK?;                        \
.var _HISTORY_SAVE_R0__3VDK?;                           \
.var _HISTORY_SAVE_R1__3VDK?;                           \
.var _HISTORY_SAVE_R2__3VDK?;                           \
.var _HISTORY_SAVE_I2__3VDK?;                           \
.PREVIOUS;                                              \
.extern _VDK_ISR_LOG_HISTORY_code__3VDK;                \
    DM(_HISTORY_SAVE_PCTOP__3VDK?) = PCSTK;             \
    POP PCSTK;                                          \
    DM(_HISTORY_SAVE_R0__3VDK?) = R0;                   \
    DM(_HISTORY_SAVE_R1__3VDK?) = R1;                   \
    DM(_HISTORY_SAVE_R2__3VDK?) = R2;                   \
    DM(_HISTORY_SAVE_I2__3VDK?) = I2;                   \
    CALL _VDK_ISR_LOG_HISTORY_code__3VDK(DB);           \
    R0 = value_;                                        \
    R1 = enum_;                                         \
    I2 = DM(_HISTORY_SAVE_I2__3VDK?);                   \
    R2 = DM(_HISTORY_SAVE_R2__3VDK?);                   \
    R1 = DM(_HISTORY_SAVE_R1__3VDK?);                   \
    R0 = DM(_HISTORY_SAVE_R0__3VDK?);                   \
    PUSH PCSTK;                                         \
    PCSTK = DM(_HISTORY_SAVE_PCTOP__3VDK?);
#else
#define VDK_ISR_LOG_HISTORY_(enum_, value_, threadID_)
#endif  
#endif  
 
#endif
 
#ifdef __cplusplus
 
#ifndef VDK_THREAD_H_
#define VDK_THREAD_H_

 
#ifndef   VDK_HISTORY_H_
#define   VDK_HISTORY_H_

#if (VDK_INSTRUMENTATION_LEVEL_==2)
namespace VDK
{
    class HistoryBuffer
    {
    public:
         
        struct HistoryEvent
        {
            VDK::Ticks      	m_Time;
            VDK::ThreadID   	m_ThreadID;
            VDK::HistoryEnum    m_Type;
            int             	m_Value;
        };
         
        HistoryBuffer(const unsigned int inNumEvents, HistoryEvent* inBufferP);

    protected:
        
        unsigned int    m_NumEvents;
        unsigned int    m_CurrentEvent;
        HistoryEvent    *m_Events;
    };
    extern VDK::HistoryBuffer   g_History;   
    
} 
#define HISTORY_(event_, value_, threadid_) g_History.AddEntry(event_, value_, threadid_)
#else
#define HISTORY_(event_, value_, threadid_) do {   } while(0)
#endif  
#endif  
 
 
#ifndef VDK_TIME_QUEUE_ELEMENT_H_
#define VDK_TIME_QUEUE_ELEMENT_H_

 
#ifndef VDK_LIST_ELEMENT_H_
#define VDK_LIST_ELEMENT_H_
 

#define LOG_ENTER_(func_name_)          do { } while(0)
#define LOG_EXIT_(func_name_)           do { } while(0)

 
namespace VDK
{
     
    template <class PointerType, class CastType = PointerType>
    class ListElement
    {
    public:
         
        ListElement()
        {
            m_NextP = static_cast<PointerType*>(this);
            m_PrevP = static_cast<PointerType*>(this);
        }
         
        inline PointerType*     Next()
                                    { return m_NextP; }
         
        inline PointerType*     Prev()
                                    { return m_PrevP; }
                            
         
        void    InsertAfter(PointerType *inListElement)
                {

                
                    static_cast<CastType*>(inListElement)->m_NextP = m_NextP;
                    static_cast<CastType*>(inListElement)->m_PrevP = static_cast<PointerType*>(this);
                    static_cast<CastType*>(m_NextP)->m_PrevP = inListElement;
                    m_NextP = inListElement;
                

                }
        bool IsInList()
	        { return (m_NextP != static_cast<PointerType*>(this)); }

    protected:
        PointerType     *m_NextP;
        PointerType     *m_PrevP;
    };
} 
#endif  
 
namespace VDK
{
    class TimeListElement
        : public VDK::ListElement<VDK::TimeListElement>
    {
	public:
         
        TimeListElement()
            : m_DeltaTicks(0)
        {
        }
         
        virtual void            Timeout();

    protected:
        int           m_DeltaTicks;
    }; 
} 
#endif  
 

 
#ifndef DEVICE_CONTROL_BLOCK_H_
#define DEVICE_CONTROL_BLOCK_H_

namespace VDK
{
	 
	class DeviceControlBlock
	{
	public:
		 
		DeviceControlBlock()
	    {
		    m_DD_DataPtr = 0;
	    }

	protected:
		void	    *m_DD_DataPtr;
        IOID    m_DeviceID;
	};
} 
#endif  
 
 
#ifndef MESSAGEQUEUE_H
#define MESSAGEQUEUE_H
 
 
#ifndef __MESSAGE_H__
#define __MESSAGE_H__

 
#ifndef __PRIORITYLISTELEMENT__
#define __PRIORITYLISTELEMENT__

namespace VDK
{
	
     
	class PriorityListElement;
    class PriorityListElementMgr : public VDK::ListElement<VDK::PriorityListElementMgr>
    {
    };
    class PriorityListElement : public PriorityListElementMgr
    {
        public:
            inline VDK::Priority& Priority()
             { return m_Priority; }
        
            inline const VDK::Priority& Priority() const
             { return m_Priority; }
        private:
            VDK::Priority    m_Priority;
    };
}
#endif  
 

 
#ifndef __IDELEMENT__
#define __IDELEMENT__
namespace VDK
{
	class IDElement	
	{
		protected:
			unsigned int				m_ID;
	};
template <class IDType> 
	class IDElementTemplate:public IDElement {
		public:
	        inline IDType& ID()
	    		{ return *(reinterpret_cast <IDType *> (&m_ID)); }
	    
	        inline const IDType& ID() const
	    		{ return *(reinterpret_cast <IDType *> (&m_ID)); }
	};
}  
#endif  

#include <new>
namespace VDK
{
#ifdef VDK_BLOCK_MEMORY_MESSAGES_
	extern PoolID g_MessagePoolID ; 
				     
#endif	
	class Message : public IDElementTemplate<MessageID>, public PriorityListElement
	{
		public:
			Message(MessageID 	inMsgID, 
					int			inPayloadType, 
					int 		inPayloadSize, 
					void 	   *inPayloadAddr):	m_PayloadP(inPayloadAddr),
												m_PayloadType(inPayloadType),
												m_NumElements(inPayloadSize)	
												{ 	m_ID = inMsgID;	
													m_Sender = static_cast<VDK::ThreadID>(0);	
													m_Owner  = static_cast<VDK::ThreadID>(0);	
													m_Target = static_cast<VDK::ThreadID>(0);	
												}

		private:
			
			int					m_PayloadType;
			void				*m_PayloadP;
			unsigned int		m_NumElements;
			VDK::ThreadID		m_Sender;
			VDK::ThreadID		m_Owner;
			VDK::ThreadID		m_Target;
	};
} 
#endif 
 

 
#ifndef QUEUE_H
#define QUEUE_H
 
#ifndef __QUEUEMGR__
#define __QUEUEMGR__


 
#ifndef __PRIORITYLISTMGR__
#define __PRIORITYLISTMGR__



namespace VDK
{
 


class PriorityListMgr
{
    public:
        PriorityListElement*  	GetNext()
                        {
                            if (ElementsPresent())
                                return static_cast<PriorityListElement*>(m_LE.Next());
                            return 0;
                        }
    
        PriorityListElement*  	GetNextUnchecked()
                        {
                                return static_cast<PriorityListElement*>(m_LE.Next());
                        }
    
        void            Insert( PriorityListElement *inPtr )
                        {
                            
                            
                            (m_LE.Prev())->InsertAfter(inPtr);
                        }
        bool            ElementsPresent()
                        {   
                            return ( (static_cast<PriorityListElement *>(m_LE.Next())) != (&m_LE) );
                        }
        bool            MultipleElementsPresent()
                        {
                            return (m_LE.Next() != m_LE.Prev());
                        }
    protected:
         
        PriorityListElementMgr    m_LE;
};
} 
#endif 
 



									 
namespace VDK
{
    class QueueMgr
    {
		
	public:
		
		
		
		Bitfield		PrioritiesWithElements() const
							{ return m_IsElementPresentAtPriority; }
	protected:
		
		
		
    
         
        PriorityListElement*     GetNextElement(PriorityListMgr inReadyElements[])
		{
			Priority priority = static_cast<Priority>(m_IsElementPresentAtPriority.FindFirstSet());
	
			return inReadyElements[priority].GetNextUnchecked();
		}
     
         
        void            Remove(PriorityListMgr inOutReadyElements[], PriorityListElement* inElementP);
    
         
        void            Insert(PriorityListMgr inOutReadyElements[], PriorityListElement* inElementP);
         
        static bool     MoveToEnd(PriorityListMgr inOutReadyElements[], PriorityListElement* inElementP);
         
        VDK::Bitfield        	m_IsElementPresentAtPriority;
    
    }; 
} 
#endif 
 

namespace VDK
{
	template <class T, int tableSize>
	class Queue : public QueueMgr
	{
		public:
	        T*   		   GetNextElement()
	        			   	{ return static_cast<T*>(VDK::QueueMgr::GetNextElement(m_ReadyElements)); }
	        T*   		   GetNextElementAtPriority(Priority priority)
	        			   	{ return static_cast<T*>(m_ReadyElements[priority].GetNext()); }
	        void           Remove(T* theElement)
						   	{ VDK::QueueMgr::Remove(m_ReadyElements, static_cast<T*>(theElement)); }
	        void           Insert(T* theElement)
						   	{ VDK::QueueMgr::Insert(m_ReadyElements, static_cast<T*>(theElement)); }
	        bool           MoveToEnd(T* theElement)
						   	{ return VDK::QueueMgr::MoveToEnd(m_ReadyElements, static_cast<T*>(theElement)); }
	        bool           MultipleElementsPresent(const VDK::Priority inPriority)
						   	{ return m_ReadyElements[inPriority].MultipleElementsPresent(); }
	    protected:
			VDK::PriorityListMgr    m_ReadyElements[tableSize];
	};
} 
#endif 
 

namespace VDK
{
        class MessageQueue : public Queue<Message, 15> 
	{
		public:
		    ~MessageQueue();
	        const VDK::Bitfield&            MsgChannelMask() const
	                                            { return m_MsgChannelMask; }
	        VDK::Bitfield&                  MsgChannelMask()
	                                            { return m_MsgChannelMask; }
	        const bool&                     WaitForMsgOnAllChannels() const
	                                            { return m_WaitForMsgOnAllChannels; }
	        bool&                           WaitForMsgOnAllChannels()
	                                            { return m_WaitForMsgOnAllChannels; }
			bool IsWaitConditionMet()
				{
					Bitfield theMaskedQueue = PrioritiesWithElements() & m_MsgChannelMask;
					return m_WaitForMsgOnAllChannels ? (theMaskedQueue == m_MsgChannelMask) : (theMaskedQueue != 0);
				}
		private:
			VDK::Bitfield				m_MsgChannelMask;		   
			bool			    		m_WaitForMsgOnAllChannels;
	};
typedef MessageQueue *MessageQueuePtr;
} 
#endif 
 


#ifndef _VDK_ABS_DEVICE_
#define _VDK_ABS_DEVICE_

 
#ifndef __IDTABLE__
#define __IDTABLE__
#include <string.h>
#include <limits.h>


namespace VDK
{
	struct IDTableElement
	{
		IDElement		    *m_ObjectPtr;
		int					m_IndexCount;
	};
	
    class IDTableMgr
    {
	    public:
	    
	  		typedef void*			Object;
	 		typedef unsigned int 	ObjectID;
	    	IDTableMgr( IDTableElement *inIDTablePtrs, int inTableSize ) :
				m_IDTable(inIDTablePtrs),
				m_TableSize(inTableSize)
			{
				memset(m_IDTable, 0, inTableSize*(sizeof(IDTableElement)));
			}
	    
	        ~IDTableMgr() {};
	         
	        int    GetNextObjectID() const;
	    
	         
	        void   AddObject(IDElement* inObjectPtr,int inID);
	    
	         
	        void   RemoveObject( const int inObjectID );
	    
	         
	        IDElement*  GetObjectPtr( const int inObjectID )
	                         {
	                             
	                             int index = Index_From_ObjectID(inObjectID);
#if (VDK_INSTRUMENTATION_LEVEL_>0)
	                             int object_count = Count_From_ObjectID(inObjectID);
	                             
	                             if ((index >= m_TableSize) || (m_IDTable[index].m_IndexCount != object_count))
									 return static_cast<IDElement*>(0); 
#endif
								 return m_IDTable[index].m_ObjectPtr;
							 }
	    
		protected:
			IDTableElement		*m_IDTable;
			int					m_TableSize;
	    
	    private:
	        IDTableMgr(){};
	        enum { kIndexBits = 9 };
#ifdef __ADSP21XX__
	        enum { kNodeBits  = 0 };
#else
	        enum { kNodeBits  = 5 };
#endif
	        enum { kIndexMask = ~ (-1 << kIndexBits) };
	        enum { kNodeMask  = ~ (-1 << kNodeBits) };
	        enum { kCountShift = ( kIndexBits + kNodeBits) };
	    public:
	         
	        static int Index_From_ObjectID(const int inObjectID)
				{ return inObjectID & static_cast<int>(kIndexMask); }
	    						
	    
	        static int Node_From_ObjectID(const int inObjectID)
				{ return (static_cast<unsigned int>(inObjectID) >> kIndexBits) & static_cast<int>(kNodeMask); }
	    
	         
	        static int Count_From_ObjectID(const int inObjectID)
				{ return (static_cast<unsigned int>(inObjectID) >> (kIndexBits + kNodeBits)); }
			int Count_For_Index(int i)
				{ return m_IDTable[i].m_IndexCount << kCountShift; }
	};
    

	template <class T, class Tid>
	class IDTable : public IDTableMgr
	{
		public:
							IDTable( VDK::IDTableElement *inIDTable, int inIndexCount ) :  
										IDTableMgr( inIDTable, inIndexCount ) {};
	        Tid				GetNextObjectID() const
								{ return static_cast<Tid>(IDTableMgr::GetNextObjectID()); }
	        void            AddObject(T* inObjectP)
								{ IDTableMgr::AddObject(static_cast<T*>(inObjectP), static_cast<int>(inObjectP->ID())); }
	        void            RemoveObject( const Tid inTid )
								{ IDTableMgr::RemoveObject(static_cast<Tid>(inTid)); }
	        T*				GetObjectPtr( const Tid inTid )
								{ return static_cast<T*>(IDTableMgr::GetObjectPtr(static_cast<Tid>(inTid))); }
		protected:
															 
		private:
	};

} 
#endif 
namespace VDK
{
	
	
	
	
	class IOAbstractBase  : public IDElementTemplate<IOID>
	{
		public:
		
		
		
		
		virtual void* DispatchFunction(DispatchID inDispatchID,DispatchUnion &inDispatchUnion) = 0;
	};
	
	
	
	
	typedef struct IODeviceTemplate		
	{
		IOAbstractBase* (*CreateFuncP)(void);
	} IODeviceTemplate;
} 
#endif  
 
#ifndef HEAP_H_
#define HEAP_H_
#include <stdlib.h>
#ifdef __ADSP219X__ 
#define _heap_malloc(heap_index,size) malloc(size)
#define heap_malloc(heap_index,size) malloc(size)
#define _heap_free(heap_index,ptr) free(ptr)
#define heap_free(heap_index,ptr) free(ptr)
#else
#ifdef __ADSPBLACKFIN__
#include <heapinfo.h>
#endif
namespace VDK{
#ifdef  __ADSP21000__
typedef char* UserID;
#else
typedef unsigned int UserID;
#endif
    struct HeapInfo {
	public:
	   UserID m_ID;
	   unsigned int m_Index;
    } ;
extern HeapInfo g_Heaps[];
    
} 
#endif
#endif 
 

namespace VDK 
{
    class DebugInfo;
    class TimeList;
	class Thread;
	struct ThreadTemplate;

    
     
    class Thread
        : public VDK::IDElementTemplate<ThreadID>, public VDK::PriorityListElement, public VDK::TimeListElement
        
    {
        
    friend void DestroyThread( const ThreadID inThreadID, bool inDestroyNow );
    public:
    public:
	void * operator new(size_t allocate_size,  ThreadType templateID);
	void * operator new(size_t allocate_size);
	void * operator new(size_t allocate_size,const nothrow_t);
	inline void operator delete(void * ptr) { ::delete ptr;}
         
    	typedef ::VDK::ThreadCreationBlock ThreadCreationBlock;
         
        typedef VDK::Thread* (*CreateFunctionP)(ThreadCreationBlock&);
    
         
        Thread(ThreadCreationBlock		&t);
    
         
        virtual ~Thread();
    
         
        virtual void Timeout();
    
    	 
        virtual void Run() = 0;
    
    	 
        virtual int ErrorHandler();

	private:
		enum { kMaxNumDataSlots = 8 }; 

		typedef enum
		{
			NoContext = 0,
			InitLevelContext,
			ISRContext,
			RuntimeContext,
			FullContext
		} ContextLevel;

    
    private:
        enum { kNumDCBs = 8 };      
        VDK::ThreadStatus	    	m_ThreadState;
        unsigned int            	m_StackSize;
        unsigned int            	*m_StackP;
#if __ADSPTS__
        unsigned int            	*m_StackP2;
#endif
		VDK::Thread::ContextLevel 	m_ContextLevel;
        unsigned int            	*m_TheContextP;
#if __ADSPTS__ 
        unsigned int            	*m_TheContextP2;
#endif
        VDK::DebugInfo     			*m_DebugInfoP;
        VDK::Bitfield               m_DCBNotUsed;       
        VDK::DeviceControlBlock  	m_DCBs[kNumDCBs];
	VDK::SystemError 			m_LastErrorType;
	int							m_LastErrorValue;
	void						*m_SlotValue[kMaxNumDataSlots];
        VDK::MessageQueuePtr           m_MessageQueuePtr;
        ThreadType              	m_TemplateID;
        VDK::Priority				m_InitialPriority;
        int                     	m_BlockedOnIndex;
        bool                    	m_TimeoutOccurred;
        bool                        m_ShouldDispatchError;
		
		static unsigned int         c_UnusedSlots;
		static void               (*c_CleanupFns[kMaxNumDataSlots]) (void *);
	protected:
		void						*m_DataPtr;
		
};
	     
	struct ThreadTemplate
    {
		int								m_EnumID;
		VDK::Priority					m_Priority;
		unsigned int					m_StackSize;
		VDK::Thread::CreateFunctionP	m_CreateFunction;
		unsigned int					m_MaxNumBreakpoints;
		bool 				m_MessagesAllowed;

#ifndef  __ADSP219X__

#ifndef __ADSPBLACKFIN__ 

		HeapID				m_Context1Heap;
#endif
		HeapID				m_Stack1Heap;
#if __ADSPTS__ 
		HeapID				m_Context2Heap;
		HeapID				m_Stack2Heap;
#endif
		HeapID 				m_ThreadStructHeap;
#endif 
	};
	struct IdleThreadInfo
    {
		unsigned int			m_StackSize;
#ifndef  __ADSP219X__ 
		HeapID				m_Heap;
#endif
    };
} 
#endif 
 

#ifndef _VDK_DRIVERS_
#define _VDK_DRIVERS_
 
#ifndef VDK_DPC_QUEUE_ELEMENT_H_
#define VDK_DPC_QUEUE_ELEMENT_H_


namespace VDK
{
    class DpcQueueElement
        : public VDK::ListElement<DpcQueueElement>
    {
	public:
         
        virtual void            Invoke();
    protected:
    }; 
} 
#endif  
 
#ifndef _VDK_ABS_DEVICE_
#define _VDK_ABS_DEVICE_


namespace VDK
{
	
	
	
	
	class IOAbstractBase  : public IDElementTemplate<IOID>
	{
		public:
		
		
		
		
		virtual void* DispatchFunction(DispatchID inDispatchID,DispatchUnion &inDispatchUnion) = 0;
	};
	
	
	
	
	typedef struct IODeviceTemplate		
	{
		IOAbstractBase* (*CreateFuncP)(void);
	} IODeviceTemplate;
} 
#endif  
#include <new>
namespace VDK
{
	
	
class DeviceDriver : public IOAbstractBase, public DpcQueueElement
{
public:
         
        virtual void Invoke();
	void * operator new(size_t allocate_size,  HeapID heap);
	void * operator new(size_t allocate_size);
	void * operator new(size_t allocate_size, const nothrow_t);
	inline void operator delete(void * ptr) { ::delete ptr;}
	
	
}; 
}  	    
#endif  
#endif  
 
#endif /* VDK_PUBLIC_H_*/

