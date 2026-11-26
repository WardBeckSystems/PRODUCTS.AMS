// ---------------------------------------------------------
// This modules does the real-time audio processing.
// ---------------------------------------------------------


#include    "sample.h"
#include    "version.h"
#include    "vumeter.h"
#include    "phasemeter.h"
#include    "ssensor.h"
#include    <stdlib.h>
#include   <signal.h> 


#include    "backgnd.h"
#include    "timer.h"
#include    "sample.h"
#include    "stddef.h"
#include    "stdlib.h"
#include    "version.h"
#include    "vumeter.h"
#include    "phasemeter.h"
#include    "ssensor.h"
incasm("def21262.h");
#include "def2126x.h"

#include <sru.h>

// Input/Output arrays.
// NOTE: Two TDM buffers are used so that the interrupt handler is able to work
//       on one array while the next array is being DMA'd in/out.
long    TDM_audio_in1[NUM_INPUTS];
long    TDM_audio_in2[NUM_INPUTS];    
float   audio_in_float[NUM_INPUTS];

long    TDM_audio_out1[NUM_OUTPUTS];
long    TDM_audio_out2[NUM_OUTPUTS];
float   audio_out_float[NUM_OUTPUTS];
float   Lt;
float   Rt;
float   Lsum;
float   Rsum;
float   Lspkr;
float   Rspkr;
float calibrate=1.0;

//long altera_data[10];
long altera_data_in[10];
long altera_data_out[10];
extern float output_gain, speaker_gain;
extern int audio_status, input_selected, channel_monitor, summing_mode, multi_mode;
extern int input_count, number_of_inputs_selected;
int multi_mask_table[11]={0x7,0x7,0xe,0xe,0x1c,0x1c,0x38,0x38,0x70,0x70,0xe0};
int multi_mask;
extern int interrupt_flag;
extern ulong monitor;
// TDM buffer pointers
int         tdm_idx = 0;
long  *TDM_audio_in[2] = {TDM_audio_in1+2, TDM_audio_in2+2};
long  *TDM_audio_out[2]= {TDM_audio_out1,TDM_audio_out2};

// -----------------------------------------------------------------
// TCB's for DMA controllers.
//
//  ECx: length of destination buffer
//  EMx: destination buffer step size
//  EIx: destination buffer index
//  GPx: general purpose register
//  CPx: chain pointer (points to last address IIx of next TCB)
//  Cx:  length of source buffer
//  IMx: source buffer step size
//  IIx: source buffer index
// -----------------------------------------------------------------
ulong rx1a_tcb1[8] = {0,0,0,0,0,10,1,(ulong)TDM_audio_in1};
ulong rx1a_tcb2[8] = {0,0,0,0,0,10,1,(ulong)TDM_audio_in2};
ulong rx3a_tcb1[8] = {0,0,0,0,0,10,1,(ulong)TDM_audio_in1+10};
ulong rx3a_tcb2[8] = {0,0,0,0,0,10,1,(ulong)TDM_audio_in2+10};

ulong tx0a_tcb1[8] = {0,0,0,0,0,10,1,(ulong)TDM_audio_out1};
ulong tx0a_tcb2[8] = {0,0,0,0,0,10,1,(ulong)TDM_audio_out2};
ulong tx2a_tcb1[8] = {0,0,0,0,0,10,1,(ulong)TDM_audio_out1+10};
ulong tx2a_tcb2[8] = {0,0,0,0,0,10,1,(ulong)TDM_audio_out2+10};

ulong tx4a_tcb1[8] = {0,0,0,0,0,10,1,(ulong)altera_data_out};
ulong tx4a_tcb2[8] = {0,0,0,0,0,10,1,(ulong)altera_data_out};

ulong rx5a_tcb1[8] = {0,0,0,0,0,10,1,(ulong)altera_data_in};
ulong rx5a_tcb2[8] = {0,0,0,0,0,10,1,(ulong)altera_data_in};

// VU/PPM Meters
float       vumeter_wspace[NUM_INPUTS*VUMETER_WSPACE_SZ+VUMETER_WSPACE_ADDER];     
ushort      vumeter_parms[VUMETER_PARMS_SZ] = {0};
VUMeter     vumeter_info = {audio_in_float,NUM_INPUTS,vumeter_wspace,vumeter_parms};

// Silence Sensor
float       ssensor_wspace[SSENSOR_WSPACE_SZ(NUM_INPUTS)];
SSensor     ssensor_info = {audio_in_float,ssensor_wspace,NUM_INPUTS};

// Phase meter
float       phmeter_wspace[PHMETER_WSPACE_SZ(NUM_INPUTS)];
PhaseMeter  phmeter_info = {audio_in_float,NUM_INPUTS,phmeter_wspace};


// ---------------------------------------------------------
// Local functions
// ---------------------------------------------------------
static void SampleIRQ(int sig);

// ---------------------------------------------------------
// Initializes the sample module.
//
// This must be called once on power-up.
// ---------------------------------------------------------
void SampleInit()
{
    int k,m;
    
    
    // Init the VU/PPM meters
    VUMeterInit(&vumeter_info);

    // Init the silence sensor
    //SSensorInit(&ssensor_info);
   
 
   // Setup SPORTS as 3 TDM pairs (0-1,2-3,4-5) in slave mode.
    // Each TDM port receives/sends 10 channels of 24-bit data (left justified).
    SetIOP(DIV0,0);
    SetIOP(DIV1,0);
    SetIOP(SPMCTL01,NCH9);
    SetIOP(SPMCTL23,NCH9);
    SetIOP(SPMCTL45,NCH9);
    //SetIOP(SPMCTL45,NCH1);//altera
    
    SetIOP(SPCTL0,SCHEN_A|SDEN_A|SLEN24|BHD|0x02|CKRE);
    SetIOP(SPCTL1,SCHEN_A|SDEN_A|SLEN24|BHD|0x02|CKRE);
    SetIOP(SPCTL2,SCHEN_A|SDEN_A|SLEN24|BHD|0x02|CKRE);
    SetIOP(SPCTL3,SCHEN_A|SDEN_A|SLEN24|BHD|0x02|CKRE);
    SetIOP(SPCTL4,SCHEN_A|SDEN_A|SLEN32|BHD|0x02|CKRE);
    SetIOP(SPCTL5,SCHEN_A|SDEN_A|SLEN32|BHD|0x02|CKRE);
    //SetIOP(SPCTL5,0x008d11f0);//altera in - dsp rx
  	//SetIOP(SPCTL4,0x008d11f0);//altera out - dsp tx
   	//SetIOP(SPCTL4,SDEN_A|SLEN32|BHD|CKRE);
    //SetIOP(SPCTL5,SDEN_A|SLEN32|BHD|CKRE);
    
    SetIOP(MR1CS0,0x03ff);
    SetIOP(MR1CS1,0);
    SetIOP(MR1CS2,0);
    SetIOP(MR1CS3,0);
    SetIOP(MR3CS0,0x03ff);
    SetIOP(MR3CS1,0);
    SetIOP(MR3CS2,0);
    SetIOP(MR3CS3,0);
    SetIOP(MR5CS0,0x03ff);
    SetIOP(MR5CS1,0);
    SetIOP(MR5CS2,0);
    SetIOP(MR5CS3,0);
    
    SetIOP(MT0CS0,0x03ff);
    SetIOP(MT0CS1,0);
    SetIOP(MT0CS2,0);
    SetIOP(MT0CS3,0);
    SetIOP(MT2CS0,0x03ff);
    SetIOP(MT2CS1,0);
    SetIOP(MT2CS2,0);
    SetIOP(MT2CS3,0);
    SetIOP(MT4CS0,0x03ff);
    SetIOP(MT4CS1,0);
    SetIOP(MT4CS2,0);
    SetIOP(MT4CS3,0);
    
    // Setup DMA controllers
    rx1a_tcb1[4] = (((ulong)rx1a_tcb2 + 7)&0x7ffff) + 0x80000;
    rx1a_tcb2[4] = (((ulong)rx1a_tcb1 + 7)&0x7ffff) + 0x80000;
    rx3a_tcb1[4] = (((ulong)rx3a_tcb2 + 7)&0x7ffff) ;
    rx3a_tcb2[4] = (((ulong)rx3a_tcb1 + 7)&0x7ffff) ;
    rx5a_tcb1[4] = (((ulong)rx5a_tcb2 + 7)&0x7ffff) ;
    rx5a_tcb2[4] = (((ulong)rx5a_tcb1 + 7)&0x7ffff) ;
    SetIOP(CPSP1A,rx1a_tcb1[4]);
    SetIOP(CPSP3A,rx3a_tcb1[4]);
    SetIOP(CPSP5A,rx5a_tcb1[4]);
    
    tx0a_tcb1[4] = (((ulong)tx0a_tcb2 + 7)&0x7ffff) ;//+ 0x80000;
    tx0a_tcb2[4] = (((ulong)tx0a_tcb1 + 7)&0x7ffff) ;//+ 0x80000;
    tx2a_tcb1[4] = (((ulong)tx2a_tcb2 + 7)&0x7ffff) ;//+ 0x80000;
    tx2a_tcb2[4] = (((ulong)tx2a_tcb1 + 7)&0x7ffff);// + 0x80000;
    tx4a_tcb1[4] = (((ulong)tx4a_tcb2 + 7)&0x7ffff) ;//+ 0x80000;
    tx4a_tcb2[4] = (((ulong)tx4a_tcb1 + 7)&0x7ffff) ;//+ 0x80000;
    SetIOP(CPSP0A,tx0a_tcb1[4]);
    SetIOP(CPSP2A,tx2a_tcb1[4]);
    SetIOP(CPSP4A,tx4a_tcb1[4]);
    
    
 
    // Add interrupt handler.
   interrupts(SIG_SP1,SampleIRQ);
    
    // Enable SPORTS multichannel mode to start process.
    SetIOP(SPMCTL01,NCH9|MCEA);
 	SetIOP(SPMCTL23,NCH9|MCEA);
  	SetIOP(SPMCTL45,NCH9|MCEA);
  	//SetIOP(SPMCTL45, MCEA|NCH1);//altera
        
}

// --------------------------------------------------------
// Sample Interrupt. 
// This is called at the system sample rate.
// --------------------------------------------------------
static void SampleIRQ(int sig)
{
asm volatile ("bit set FLAGS FLG0;l0=0;l1=0;bit clr FLAGS FLG0;");
	
//asm volatile ("bit clr FLAGS FLG0;");
    int     k,temp;
    long    *TDM_in = TDM_audio_in[tdm_idx];        // Get current TDM buffers.
    long    *TDM_out= TDM_audio_out[tdm_idx];
    float swap1;
    float swap2;
    float multiplier;
    
    
    SRU (HIGH,DAI_PB19_I); 	//sample_time flag
    	
    //	if (interrupt_flag == 0)
    	interrupt_flag = 1;
	
    		
    	
    // Swap buffers for next time.
    
    tdm_idx = tdm_idx ? 0:1;
    
   
    
    #if TEST_SAMPLE_TIME==1
    SetIOPBits(F,FLG4);        // For testing only
    #endif

    // Echo inputs to outputs
//    for(k=0;k < min(NUM_INPUTS,NUM_OUTPUTS);k++)
//        TDM_out[k] = TDM_in[k];
   
      
	int i=0;
 
    
    // Convert TDM inputs to floating-point.
    for(k=0;k < (NUM_INPUTS-4);k++){   
    //	i=input_map[k];
        asm(" %0 = float %1 by %2;" : "=F" (audio_in_float[k]) : "d" (TDM_in[k]), "d" (-23));
    	}

  	i=((altera_data_in[3]&0x0f000000)>>24);//start position
   //	i=0;
   multi_mask=multi_mask_table[i];
  
    	Lt=(audio_in_float[i+0]+(.707*audio_in_float[i+2])-(.707*audio_in_float[i+4])-(.707*audio_in_float[i+5]));
     	Rt=(audio_in_float[i+1]+(.707*audio_in_float[i+2])+(.707*audio_in_float[i+4])+(.707*audio_in_float[i+5]));	
    
    
     //Lt=Lt*.32;
     //Rt=Rt*.32; 
     
     if  ((altera_data_in[3]&0x00800000)==0) {//if not in dolby mode
    	 if ((altera_data_in[8] & 7) != 0){
     		Lt=0;
    		 Rt=0;	
    	 }
     }
    	 	
    	 	
    //Lt/Rt on 8.
    	if (((altera_data_in[4]&0x00020000)!=0) |((altera_data_in[3]&0x00800000)!=0)) {//aes 8= Lt/Rt  	
    	audio_in_float[14]=Lt;
   		audio_in_float[15]=Rt;
    	}
    	
    // Do Phase metering
   	 PhaseMeterCalc(&phmeter_info);

    // Do VU metering
    VUMeterCalc(&vumeter_info);
	
         
    // mute Dolby signals except in cat mode
     //*  
     if ((altera_data_in[3]&0x00800000)==0){
 	i=1; 
    for(k=0;k < 17;k=k+2){
    	if ((altera_data_in[8] & i) != 0){
        	audio_in_float[k+0]=0;
         	audio_in_float[k+1]=0;
         	}
        i<<=1;
        }
     }
   //*/       
 	   	Lsum=0.0;
    	Rsum=0.0;
   					if ((altera_data_in[3]&0x1)!=0){
						Lsum=Lsum +audio_in_float[0];
						Rsum=Rsum +audio_in_float[1];}
					if ((altera_data_in[3]&0x2)!=0){
						Lsum=Lsum +audio_in_float[2];
						Rsum=Rsum +audio_in_float[3];}
					if ((altera_data_in[3]&0x4)!=0){
						Lsum=Lsum +audio_in_float[4];
						Rsum=Rsum +audio_in_float[5];}
					if ((altera_data_in[3]&0x8)!=0){
						Lsum=Lsum +audio_in_float[6];
						Rsum=Rsum +audio_in_float[7];}
					
					if ((altera_data_in[3]&0x10)!=0){
						Lsum=Lsum +audio_in_float[8];
						Rsum=Rsum +audio_in_float[9];}
					if ((altera_data_in[3]&0x20)!=0){
						Lsum=Lsum +audio_in_float[10];
						Rsum=Rsum +audio_in_float[11];}
					if ((altera_data_in[3]&0x40)!=0){
						Lsum=Lsum +audio_in_float[12];
						Rsum=Rsum +audio_in_float[13];}
					if ((altera_data_in[3]&0x80)!=0){
						Lsum=Lsum +audio_in_float[14];
						Rsum=Rsum +audio_in_float[15];}
     	
     	audio_in_float[16]=Lsum;//used for sum phase delayed by one sample
    	audio_in_float[17]=Rsum;
    
    	// adjust level
    for(k=0;k < (NUM_INPUTS-4);k++){   
        audio_out_float[k] = audio_in_float[k] * output_gain;
     	}
  
    Lspkr=Lsum;
   	Rspkr=Rsum;
     	
    if ((altera_data_in[3]&0x80800000)!=0)
   //if mix down modeor dolby mode{
    {
   		if ((altera_data_in[4]&0x00010000)==0) {//5.1 monitor
           		
  			if ((altera_data_in[3]&0xff)==multi_mask){	
   					Lspkr=Lt;//+Lsum;
   					Rspkr=Rt;//+Rsum;
  				}
  	  	   	}
   	}
   
   	
   
   //stereo monitor
   		 if (channel_monitor == 0){
    			Rspkr = Lspkr;//* speaker_gain;
    		}
    	else if (channel_monitor == 1){
    		Lspkr = Rspkr;//* speaker_gain;
  		    		}
    	
  
    		
    if ((altera_data_in[4]&0x00010000)!=0) {//5.1 monitor
   	
  		if (((altera_data_in[3]&0xff)!=0x7)|((altera_data_in[2]&0x10000)!=0x0)){
  	
	  		audio_out_float[0] = Lspkr*output_gain;
  			audio_out_float[1] = Rspkr*output_gain;
  			audio_out_float[2] = 0;
  			audio_out_float[3] = 0;
  			audio_out_float[4] = 0;
  			audio_out_float[5] = 0;
  		  }
  	}
  			audio_out_float[16] = Lspkr* speaker_gain;
  			audio_out_float[17] = Rspkr* speaker_gain;
 
  			
  			

	if ((TDM_in[-2]==0x0) && (TDM_in[-1]==0xffffffff) && (TDM_in[17]==0x0) && (TDM_in[16]==0xffffffff)){
		TDM_out[0] = 0xaaaaaaaa;
		TDM_out[1] = 0xaaaaaaaa;
		}
	else{
			
		TDM_out[0] = 0x0;
		TDM_out[1] = 0x0;
		}
		
		  
    //for(k=0;k < min(NUM_INPUTS,NUM_OUTPUTS);k++){
    for(k=0; k < NUM_INPUTS-2; k++){
      
    	if (audio_out_float[k]>.9999990)
    		audio_out_float[k]=.9999999;
    	if (audio_out_float[k]<=-1.0)
    		audio_out_float[k]=-1.0;
    	}
    	
	//float to Fixed conversion
	for(k=0;k < (NUM_OUTPUTS-2);k++)
          asm("%0 = fix %1 by %2;":"=d" (TDM_out[k+2]):"F"(audio_out_float[k]),"d" (23));
     
    
    SRU (LOW,DAI_PB19_I); 	//sample_time flag

}






