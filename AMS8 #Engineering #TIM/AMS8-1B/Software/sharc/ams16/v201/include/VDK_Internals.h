#ifndef VDK_INTERNALS_H_
#define VDK_INTERNALS_H_
 
#ifdef __EXCEPTIONS
#error "VDK does not support exceptions"
#endif
 
#ifndef SEMAPHORE_H_
#define SEMAPHORE_H_
 
#ifndef VDK_THREADLIST_H_
#define VDK_THREADLIST_H_
 
#ifndef VDK_THREAD_H_
#define VDK_THREAD_H_
 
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
 

 
#ifndef __PRIORITYLIST__
#define __PRIORITYLIST__

namespace VDK
{
	template <class T>
	class PriorityList : public PriorityListMgr
	{
		public:
			T*		GetNext()
				{ return static_cast<T*>(PriorityListMgr::GetNext()); }
	        void	Insert( T* inPtr )
				{ PriorityListMgr::Insert(inPtr); }
	};
} 
#endif 
 

namespace VDK
{
    class ThreadList : public PriorityList<Thread>
    {
    };
} 
#endif 
 

 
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
 

namespace VDK{
    class Thread;
    extern HeapID g_SemaphoreHeap;
    class Semaphore :
        public IDElementTemplate<SemaphoreID>, public VDK::TimeListElement, public DpcQueueElement
    {
		friend bool	PendSemaphore (const SemaphoreID inSemaphoreID, const Ticks inTimeout);
		friend void	PostSemaphore (const SemaphoreID inSemaphoreID);
        
    public:    
    
		Semaphore( VDK::SemaphoreID inEnumValue,  unsigned int inInitialValue, unsigned int inMaxCount,
								VDK::Ticks inInitialDelay, VDK::Ticks inPeriod);
    

    private:
        VDK::ThreadList  	m_PendingThreads;
        VDK::Ticks       	m_Period;
		unsigned int		m_MaxCount;
		unsigned int		m_Value;
    };
    struct SemaphoreInfo {
	public:

	   SemaphoreID m_ID;
	   unsigned int m_InitialValue;
	   unsigned int m_MaxCount;
	   VDK::Ticks m_InitialDelay;
	   VDK::Ticks m_Period;
    } ;
    
} 
#endif 
 


 
#ifndef __EVENT_H__
#define __EVENT_H__



namespace VDK
{
    class Event : public IDElementTemplate<EventID>
    {
	friend bool PendEvent( const EventID inEventID, const Ticks inTimeout );
        Event(Event&);
    public:
    
         
		Event(EventID inID, bool inAllBitsMatch, 
					VDK::Bitfield inMask, VDK::Bitfield inVector);

    
    private:
        bool          		m_Value;
        VDK::ThreadList		m_PendingThreads;
        VDK::EventData		m_EventData;
    };
    extern VDK::Bitfield    g_EventHasReadyThreads; 
    extern VDK::Event       g_Events[];     
    extern unsigned int	    kNumEvents;     
} 
#endif 
 

 
#ifndef EVENTBIT_H_
#define EVENTBIT_H_

namespace VDK
{
    extern VDK::Bitfield    g_EventBitState;   	        
    extern VDK::Bitfield    g_EventBitNeedsRecalculate; 
    extern VDK::Bitfield    g_EventNeedsRecalculate;    
    extern unsigned int     kNumEventBits;  			
    class EventBit
    {
    public:

    private:
    
        VDK::Bitfield   m_DependentEvents;
    };
	
	
	
	
	
    extern VDK::EventBit    g_EventBits[];  			

} 
#endif  
 

#ifndef _VDK_INTVECTOR_H_
#define _VDK_INTVECTOR_H_
#if defined (__ADSP21266__)
#include <DEF21266.h>
#elif defined (__ADSP21267__)
#include <DEF21267.h>
#elif defined (__ADSP21261__)
#include <DEF21261.h>
#else
#include <def21262.h>
#endif
#ifndef __ECC__
#undef  __ADSP21020__	 
#define INTVECTOR(IntVectorSeg, ServiceRoutine)\
												\
.SECTION/pm	   	IntVectorSeg;			   	\
.extern ServiceRoutine;					   	\
.extern __InvalidAdr;							\
.global __ ## IntVectorSeg;				   	\
__ ## IntVectorSeg: JUMP ServiceRoutine (DB);  \
				    BIT CLR MODE1 IRPTEN;		\
					NOP;				 		\
					CALL __InvalidAdr;			
#else
#define QUOTED_(X) QUOTED_ARG_(X)
#define QUOTED_ARG_(X) #X
 
#define INTVECTOR(IntVectorSeg, ServiceRoutine) \
asm(".SECTION/pm " QUOTED_(IntVectorSeg) "; \
.extern " QUOTED_(ServiceRoutine) "; \
.extern __InvalidAdr;					\
.global __" QUOTED_(IntVectorSeg) ";   	\
__" QUOTED_(IntVectorSeg) ": JUMP " QUOTED_(ServiceRoutine) " (DB);	\
 BIT CLR MODE1 0x00001000;					\
 NOP;				 					\
 CALL __InvalidAdr;						\
.PREVIOUS;");
#endif  
#endif  
 
#ifndef _VDK_MEM_POOL_H_
#define _VDK_MEM_POOL_H_


namespace VDK
{





class MemoryPool : public IDElementTemplate<PoolID>
{
public:



struct block
{
	void* next;
};
	 MemoryPool(PoolID id) : m_BlkTop(0),m_NumFreeBlks(0),m_PoolStart(0),
	 							m_BlkCreatCount(0),m_TotalNumBlks(0), m_WhichHeap(0)
	 {
		ID() = id; 
	 }
	~MemoryPool();

private:
	  void*               m_BlkTop;        
	  void*               m_PoolStart;     
	  									   
	  unsigned int        m_BlkSize;       
	  unsigned int        m_NumFreeBlks;   
	  unsigned int        m_BlkCreatCount; 
	  unsigned int        m_TotalNumBlks;  
          int 		      m_WhichHeap;
};
      typedef struct BootPoolInfo
      {
              unsigned int inPoolID;
              unsigned int inBlockSize;
              unsigned int inNumBlocks;
              unsigned int inLazyCreate;
              int inWhichHeap;
      }BootPoolInfo;
}  
#endif  
 
 
#ifndef __MEMORYPOOLTABLE__
#define __MEMORYPOOLTABLE__



namespace VDK
{
	class MemoryPoolTable : public IDTable<VDK::MemoryPool,VDK::PoolID>
	{
		public:
			MemoryPoolTable(VDK::IDTableElement *inIDTable, int inTableSize)
				: IDTable<VDK::MemoryPool,VDK::PoolID>(inIDTable, inTableSize)
				{};
			VDK::MemoryPool* WhichPoolPointer(void *inBlkPtr);
	};
} 
#endif  
 
#ifndef __THREADTABLE__
#define __THREADTABLE__


namespace VDK {
    class ThreadTable : public IDTable < Thread, ThreadID > {
    public:
        ThreadTable(VDK::IDTableElement inIDTable[], int inTableSize) : IDTable< Thread, ThreadID >(inIDTable, inTableSize) { };
    };
} 
#endif  
 

 
#ifndef _VDK_DEVICE_FLG_
#define _VDK_DEVICE_FLG_



namespace VDK
{
extern HeapID g_DeviceFlagHeap;
class DeviceFlag : public IDElementTemplate<DeviceFlagID>, public ThreadList
{
public:
	 DeviceFlag(DeviceFlagID id) 
	 {
		ID() = id; 
	 }
};
}  
#endif  
 
 
#ifndef _DEVICE_FLAG_TABLE_
#define _DEVICE_FLAG_TABLE_



namespace VDK
{
	class DeviceFlagTable : public IDTable<VDK::DeviceFlag,VDK::DeviceFlagID>
	{
		public:
			DeviceFlagTable(VDK::IDTableElement *inIDTable, int inTableSize)
				: IDTable<VDK::DeviceFlag,VDK::DeviceFlagID>(inIDTable, inTableSize)
				{};
	};
} 
#endif  
 
#ifndef __SEMAPHORETABLE__
#define __SEMAPHORETABLE__



namespace VDK
{
	class SemaphoreTable : public IDTable<Semaphore,SemaphoreID>
	{
		public:
			SemaphoreTable(VDK::IDTableElement *inIDTable, int inTableSize)
				: IDTable<Semaphore,SemaphoreID> (inIDTable, inTableSize)
				{};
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
#ifndef _IO_DEVICE_TABLE_
#define _IO_DEVICE_TABLE_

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
namespace VDK
{
class IODeviceTable : public IDTable<VDK::IOAbstractBase,VDK::IOID>
{
public:
			IODeviceTable(VDK::IDTableElement *inIDTable, int inTableSize)
				: IDTable<VDK::IOAbstractBase,VDK::IOID>(inIDTable, inTableSize)
				{};
};
}  
#endif  
#ifndef _VDK_DRIVERS_
#define _VDK_DRIVERS_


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
#ifndef __IDE_TYPEDEF_H__
#define __IDE_TYPEDEF_H__





	 
	
	#ifndef ASM_OFFSETS_H_
	#define ASM_OFFSETS_H_
	
	
	#define OFFSET_IDTableMgr_m_TableSize_ (1)
	#define OFFSET_IDTableMgr_m_IDTable_ (0)
	#define OFFSET_IDTableElement_m_ObjectPtr_ (0)
	#define OFFSET_IDTableElement_m_IndexCount_ (1)
	#define OFFSET_Semaphore_m_Value_ (12)
	#define OFFSET_Semaphore_m_PendingThreads_ (8)
	#define OFFSET_Semaphore_m_PendingThreads_m_LE_ (8)
	#define OFFSET_Semaphore_m_PendingThreads_m_LE_m_NextP_ (8)
	#define OFFSET_Semaphore_m_MaxCount_ (11)
	#define OFFSET_Semaphore_m_Period_ (10)
	#define SIZEOF_Semaphore_ (14)
	#define ENUM_kSemaphoreBlockedWithTimeout_ (4)
	
	#define SIZEOF_ThreadList_ (2)
	#define OFFSET_PriorityListElement_m_NextP_ (0)
	#define OFFSET_PriorityListElement_m_PrevP_ (1)
	
	#define OFFSET_TimeListElement_m_NextP_ (0)
	#define OFFSET_TimeListElement_m_PrevP_ (1)
	#define OFFSET_TimeListElement_m_DeltaTicks_ (2)
	
	#define OFFSET_TimeList_DpcQueueElement_m_NextP_ (0)
	#define OFFSET_TimeList_DpcQueueElement_m_PrevP_ (1)
	#define OFFSET_TimeList_m_TheList_m_NextP_ (3)
	#define OFFSET_TimeList_m_TheList_m_PrevP_ (4)
	#define OFFSET_TimeList_m_TheList_m_DeltaTicks_ (5)
	
	#define OFFSET_DpcQueueElement_m_NextP_ (0)
	#define OFFSET_DpcQueueElement_m_PrevP_ (1)
	
	#define OFFSET_DpcQueue_m_TheList_m_NextP_ (0)
	#define OFFSET_DpcQueue_m_TheList_m_PrevP_ (1)
	
	#define OFFSET_Thread_m_Priority_ (3)
	#define OFFSET_Thread_TimeListElement_m_NextP_ (4)
	#define OFFSET_Thread_TimeListElement_m_PrevP_ (5)
	#define OFFSET_Thread_TimeListElement_m_DeltaTicks_ (6)
	#define OFFSET_Thread_m_ID_ (0)
	#define OFFSET_Thread_m_ThreadState_ (8)
	#define OFFSET_Thread_m_StackSize_ (9)
	#define OFFSET_Thread_m_StackP_ (10)
	#define OFFSET_Thread_m_ContextLevel_ (11)
	#define OFFSET_Thread_m_TheContextP_ (12)
	#define OFFSET_Thread_m_DebugInfoP_ (13)
	#define ENUM_Thread_NoContext_ (0)
	#define ENUM_Thread_InitLevelContext_ (1)
	#define ENUM_Thread_ISRContext_ (2)
	#define ENUM_Thread_RuntimeContext_ (3)
	
	#define OFFSET_DebugInfo_m_nNumTimesRun_ (0)
	#define OFFSET_DebugInfo_m_llRunStartCycles_ (3)
	#define OFFSET_DebugInfo_m_llRunLastCycles_ (5)
	#define OFFSET_DebugInfo_m_llRunTotalCycles_ (7)
	#define OFFSET_DebugInfo_m_tRunStartTime_ (10)
	#define OFFSET_DebugInfo_m_tRunLastTime_ (11)
	#define OFFSET_DebugInfo_m_tRunTotalTime_ (12)
	
	#define SIZEOF_HistoryBuffer_HistoryEvent_ (4)
	#define OFFSET_HistoryBuffer_m_NumEvents_ (0)
	#define OFFSET_HistoryBuffer_m_CurrentEvent_ (1)
	#define OFFSET_HistoryBuffer_m_Events_ (2)
	#define ENUM_VDK_kSemaphorePosted_ (-2147483646)
	#define ENUM_VDK_kEventBitSet_ (-2147483644)
	#define ENUM_VDK_kEventBitCleared_ (-2147483643)
	#define ENUM_VDK_kDeviceActivated_ (-2147483639)
	#define ENUM_VDK_kThreadStatusChange_ (-2147483637)
	#define OFFSET_HistoryEvent_m_Time_ (0)
	#define OFFSET_HistoryEvent_m_ThreadID_ (1)
	#define OFFSET_HistoryEvent_m_Type_ (2)
	#define OFFSET_HistoryEvent_m_Value_ (3)
	
	#define SIZEOF_EventBit_ (1)
	#define SIZEOF_IDElement_ (1)
	
	#define POINTER_CONVERSION_Thread_TO_TimeListElement_ (4)
	#define POINTER_CONVERSION_TimeList_TO_DpcQueueElement_ (0)
	#define POINTER_CONVERSION_Semaphore_TO_DpcQueueElement_ (5)
	#define POINTER_CONVERSION_DeviceDriver_TO_DpcQueueElement_ (2)
	
	
	#endif  
	
	
typedef VDK::MemoryPool				IDE_MemoryPool;
typedef VDK::Thread 				IDE_Thread;
typedef VDK::Semaphore 				IDE_Semaphore;
typedef VDK::Message 				IDE_Message;
typedef VDK::DeviceFlag 			IDE_DeviceFlag;
typedef VDK::IDElement				IDE_Element;
typedef VDK::TimeListElement		IDE_TimeListElement;
typedef VDK::MsgChannel				IDE_MsgChannel;


IDE_Thread*  			IDE_ThreadPtr;
IDE_Semaphore*			IDE_SemaphorePtr;
IDE_Message*			IDE_MessagePtr;
IDE_Element* 			IDE_IDElementPtr;
IDE_MemoryPool*			IDE_MemoryPoolPtr;
IDE_DeviceFlag* 		IDE_DeviceFlagPtr;
IDE_TimeListElement*	IDE_TimeListElementPtr;
IDE_MsgChannel*			IDE_MsgChannelPtr;


typedef VDK::SemaphoreID 	IDE_SemaphoreID;
typedef VDK::EventID	 	IDE_EventID;
typedef VDK::EventBitID	 	IDE_EventBitID;
typedef VDK::DeviceFlagID 	IDE_DeviceFlagID;
typedef VDK::PoolID 		IDE_MemoryPoolID;
IDE_SemaphoreID*		IDE_SemaphoreIDPtr;
IDE_EventID*			IDE_EventIDPtr;
IDE_EventBitID*			IDE_EventBitIDPtr;
IDE_DeviceFlagID*		IDE_DeviceFlagIDPtr;
IDE_MemoryPoolID*		IDE_MemoryPoolIDPtr;







namespace VDK
{
int g_Sem_ThreadBaseOffset =  SIZEOF_IDElement_; 
}

#endif  
 
#ifndef __MESSAGETABLE__
#define __MESSAGETABLE__



namespace VDK
{
	class MessageTable : public IDTable<Message, MessageID>
	{
		public:
			MessageTable(VDK::IDTableElement *inIDTable, int inTableSize)
				: IDTable<Message,MessageID>(inIDTable, inTableSize)
				{};
	};
} 
#endif  
 



 
#endif /* VDK_INTERNALS_H_*/

