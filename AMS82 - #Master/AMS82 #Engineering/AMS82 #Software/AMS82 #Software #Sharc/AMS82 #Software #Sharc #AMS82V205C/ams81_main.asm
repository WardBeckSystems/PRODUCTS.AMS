/* ********************************************************/
/*                        AM#82    Ward-Beck Systems      */
/*                        ADSP-21065L MAIN                */
/*                        DSB March 7,2002                */
/* *******************************************************/
#define version 'V101';
#include 	"def21065l.h"
#include 	"new65Ldefs.h"
//#include	"MACROS.ASM"
#include "vumeter.h"
#include "stddef.h"
#include "phasemeter.h"
.global start;
.global main;
.global sport0_isr;
.global sport1_isr;
.global shifter;
.section /dm dmblock1;

// Serial Ports I/O DMA memory
.var TDM_IN_audio[10];	//do not move
.var audio_in_float[10];//do not move
.var audio_out_float[10];	//do not move
.var TDM_OUT_audio[10];	//do not move

.var TDM_IN_ctl[20];	//
.var TDM_OUT_ctl[20];	//

//meter shift data
.var shift_data[24];
.var mux_count=0;
.global	mux_count;

.var vu_data[256]="ams82_vu_data1.dat";// 
.var vu_data2[256]="ams82_vu_data2.dat";// 
//.var tone_freq[4];
//.var pic_out_data[17]=1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,0xaa;
// sport1 tcb initialization

//////////////////////////////////////////////////////////////////////////////
// sport0 tcb initialization
.global tcb0_rx0a;
//.global tcb1_rx0b;
.global tcb4_tx0a;
//.global tcb5_tx0b;

.var tcb0_rx0a[8]=0,0,0,0,tcb0_rx0a+7+0x20000,10,1,TDM_IN_audio;
//.var tcb1_rx0b[8]=0,0,0,0,tcb1_rx0b+7,2,1,dma_in_left_0b;
.var tcb4_tx0a[8]=0,0,0,0,tcb4_tx0a+7,10,1,TDM_OUT_audio;
//.var tcb5_tx0b[8]=0,0,0,0,tcb5_tx0b+7,2,1,dma_out_left_0b;

// sport1 tcb initialization
.var tcb2_rx1a[8]=0,0,0,0,tcb2_rx1a+7+0x20000,20,1,TDM_IN_ctl;///RX
.var tcb6_tx1a[8]=0,0,0,0,tcb6_tx1a+7,20,1,TDM_OUT_ctl;//TX
.global tcb2_rx1a;
.global tcb6_tx1a;


/// floating point audio trim table in block0 
.var trim[256]="trim_data.dat";	//-15dB to +15dB=0 to 255
.var volume[256]="ams81_volume_table.dat";// off to +12dB=0 to 255
.var halfdb_data[256]="halfdb_data.dat";// off,-97 to +30dB=0 to 255
/// sin table in 2's compliment
.var sin_table[2400]="sin2400table.dat";

/////////////////////////////////////////////


#define NUM_INPUTS  8
// VU/PPM Meters
.var    vumeter_wspace[NUM_INPUTS*VUMETER_WSPACE_SZ+VUMETER_WSPACE_ADDER];
.var    vumeter_parms[VUMETER_PARMS_SZ] = 0;
.var    vumeter_info[VUMETER_SZ] = audio_in_float,NUM_INPUTS,vumeter_wspace,vumeter_parms;

// Phase meters
.var    phmeter_wspace[PHMETER_WSPACE_SZ(NUM_INPUTS)];
.var    phmeter_info[PHMETER_SZ] = audio_in_float,NUM_INPUTS,phmeter_wspace;
//
//8 bit vu,pk and phase results - 8 bit for look-up tables
.var vu_results[10];
.var pk_results[10];
.var phase_results[5];

.var meter_cal=-6;//-6;	//-6=-20dBFS

//.var cal_data[7]=-4,0,4,8,12,16,20;
.var cal_data[8] = -4, 0, 4, 8, 12, 16, 20, -1;


 .var output_gain[28];
 
 .var astat_save;
.section /pm pmblock0;


///---------------- START -------------------------////
start:
//initialize sel registers for shifter
  
#define sel_1 b#00000000000000000000000100000000
#define sel_2 b#00000000000000000000001000000000
#define sel_3 b#00000000000000000000010000000000
#define sel_4 b#00000000000000000000100000000000
#define sel_5 b#00000000000000000001000000000000
#define sel_6 b#00000000000000000010000000000000
#define sel_7 b#00000000000000000100000000000000
#define sel_8 b#00000000000000001000000000000000

	r0=sel_8;
	dm(shift_data)=r0;
	r0=sel_7;
	dm(shift_data+3)=r0;
	r0=sel_6;
	dm(shift_data+6)=r0;
	r0=sel_5;
	dm(shift_data+9)=r0;
	r0=sel_4;
	dm(shift_data+12)=r0;
	r0=sel_3;
	dm(shift_data+15)=r0;
	r0=sel_2;
	dm(shift_data+18)=r0;
	r0=sel_1;
	dm(shift_data+21)=r0;

// Init various modules. This must be done before the sport ISR is called.
// I'm assuming the ISR will not get called until the audio clocks are enabled.
		
// VUMeterInit(&vumeter_info);
    f1=0.0;
    r4=vumeter_info;
    ccall(_VUMeterInit);


	bit set mode1 RND32|ALUSAT|IRPTEN;//ROUND32,SATURATE ALU OPERATIONS,ENABLE INTERRUPTS;;;m
	bit set IMASK TMZLI;	//enable timer 2 interrupt
//********************************************************
//////////////////      MAIN     /////////////////////////
//********************************************************
main:
	//	jump main;
 // -----------------------------------------------------------
 // Get Meter values - Loop over all channels.
 // -----------------------------------------------------------
    r5 = 0;    // R5 = channel counter (zero based)
	b0=vu_results;
	m0=1;
	l0=0;
	b1=pk_results;
	l1=0;
	b2=phase_results;
	l2=0;
	r3=dm(meter_cal);
	r14=0;//low clip
	r15=255;//high clip
main_vuloop:
// Get VU value
    r4 = vumeter_info;
    r8 = r5;
    r12 = VUMETER_PARM_VU;
   ccall(_VUMeterGet);
    // R0 contains the VU value (0-255) this should be stored wherever you want it.
	r0=r0+r3;//cal
	r4=-6;//3 dB correction+cal
	r0=r4+r0;
	
	r0=max(r0,r14);
	r0=min(r0,r15);
	dm(i0,m0)=r0;//save vu result
    // Get PPM value
    r4 = vumeter_info;
    r8 = r5;
    r12 = VUMETER_PARM_PPMPEAK;
   ccall(_VUMeterGet);
	r0=r0+r3;//3 dB correction
	r0=max(r0,r14);
	r0=min(r0,r15);
    // R0 contains the PPM value (0-255) this should be stored wherever you want it.
	dm(i1,m0)=r0;//save vu result
// /*  
   // Get Phase value (only even # channels)
    btst r5 by 0;
    if not sz jump (pc,no_phase);
    r4 = phmeter_info;
    r8 = r5;
   ccall(_PhaseMeterGet);
    // R0 contains the Phase value (0-255).
	r0=max(r0,r14);
	r0=min(r0,r15);
	dm(i2,m0)=r0;//save phase result
no_phase:	
//	 */ 
	// Increment the channel number and go-around again.
    r5 = r5+1;
    r0 = NUM_INPUTS;
    comp(r5,r0);
    if lt jump main_vuloop;
    
//	call shifter;
//	call translate_meter_results;
	idle;
	//	bit clr mode1 IRPTEN;//ROUND32,SATURATE ALU OPERATIONS,ENABLE INTERRUPTS;;;m

	call shifter;
	//	bit set mode1 IRPTEN;//ROUND32,SATURATE ALU OPERATIONS,ENABLE INTERRUPTS;;;m

	nop;
		l1=0;
	b1=volume;				
	b0=output_gain;
	m0=1;			
	l0=0;
	b8=TDM_IN_ctl+10;
	m1=0;
   // This version will ramp each floating-point gain toward the desired gain.
    // This may be called periodically from another routine (such as the timer interrupt),
    // but the RAMP_TC should be changed.

    #define RAMP_TC 0.019999   
    
    f7 = RAMP_TC;                       // F7 = Ramp time constant (alpha)
    lcntr=7, do gain_loop1 until lce;
        r0=pm(i8,1);                       //gain data from tdm ctl in
    	r3=fext r0 by 24:8;                //extract ch1 gain
    	m2=r3;                             //modifier equals 8 bit gain
    	f1=dm(i0,m1);                      // F2 = current float-gain    
    	f2=dm(m2,i1);                      // F1 = target float-gain from look up table
    	f2=f2-f1;                          // F2 = (curr-target)
    	f2=f2*f7;                          // F2 = (curr-target) * alpha
    	f1=f1+f2;                          // F1 = target + (curr-target) * alpha
  
    	r3=fext r0 by 16:8,dm(i0,m0)=f1;	//extract next ch gain & save previous float gain
    	m2=r3;                             //modifier equals 8 bit gain
    	f1=dm(i0,m1);                      // F2 = current float-gain    
    	f2=dm(m2,i1);                      // F1 = target float-gain from look up table
    	f2=f2-f1;                          // F2 = (curr-target)
    	f2=f2*f7;                          // F2 = (curr-target) * alpha
    	f1=f1+f2;                          // F1 = target + (curr-target) * alpha

    	r3=fext r0 by 8:8,dm(i0,m0)=f1;		//extract chx gain	 & save previous float gain
    	m2=r3;                             //modifier equals 8 bit gain
    	f1=dm(i0,m1);                      // F2 = current float-gain    
    	f2=dm(m2,i1);                      // F1 = target float-gain from look up table
    	f2=f2-f1;                          // F2 = (curr-target)
    	f2=f2*f7;                          // F2 = (curr-target) * alpha
    	f1=f1+f2;                          // F1 = target + (curr-target) * alpha

    	r3=fext r0 by 0:8,dm(i0,m0)=f1;		//extract chx gain & save previous float gain
    	m2=r3;                             //modifier equals 8 bit gain
    	f1=dm(i0,m1);                      // F2 = current float-gain    
    	f2=dm(m2,i1);                      // F1 = target float-gain from look up table
    	f2=f2-f1;                          // F2 = (curr-target)
    	f2=f2*f7;                          // F2 = (curr-target) * alpha
    	f1=f1+f2;                          // F1 = target + (curr-target) * alpha
gain_loop1:	
    	dm(i0,1)=f1;	
	
	
	
//reg19  mix is first gains CH1,2,3,4	
//reg10 out8 mix is first gains CH5,6,7,8		
//reg11 out8 mix is first gains CH9,10,x,x				
//reg12 out9 mix is first gains CH1,2,3,4	
//reg13 out9 mix is first gains CH5,6,7,8		
//reg14 out9 mix is first gains CH9,10,x,x			
//reg15 out10 mix is first gains CH1,2,3,4	
//reg16 out10 mix is first gains CH5,6,7,8		
//reg17 out10 mix is first gains CH9,10,x,x		
/*							
lcntr=7,do gain_loop1 until lce;
							
				
	r0=pm(i8,1);						//gain data from tdm ctl in
	r3=fext r0 by 24:8;					//extract ch1 gain
	m2=r3;								//modifier equals 8 bit gain
	f1=dm(m2,i1);						//floating point gain from look up table
	r3=fext r0 by 16:8,dm(i0,m0)=f1;	//extract next ch gain & save previous float gain
	m2=r3;								//modifier equals 8 bit gain
	f1=dm(m2,i1);						//floating point gain from look up table
	r3=fext r0 by 8:8,dm(i0,m0)=f1;		//extract chx gain	 & save previous float gain
	m2=r3;								//modifier equals 8 bit gain
	f1=dm(m2,i1);						//floating point gain from look up table
	r3=fext r0 by 0:8,dm(i0,m0)=f1;		//extract chx gain & save previous float gain
	m2=r3;
	f1=dm(m2,i1);
	dm(i0,1)=f1;
	gain_loop1:	
	nop;			
	
	//*/
	
	r0=dm(TDM_IN_ctl+17);
	r1=lshift r0 by -24;
	r2=7;
	r1=r2 and r1;
	b0=cal_data;
	m0=r1;
	r1=dm(m0,i0);
	dm(meter_cal)=r1;
	
	r0=dm(TDM_IN_ctl+19);
	r1=0xffffffff;
	r0=r0 and r1;
	dm(TDM_OUT_ctl+19)=r0;//control register one loop through from atmel
	
	r0=dm(TDM_IN_ctl+18);
	r1=0xffffffff;
	r0=r0 and r1;
	dm(TDM_OUT_ctl+18)=r0;//control register two loop through from atmel
	
	r0=	0x56323031;//version;//201';
	dm(TDM_OUT_ctl+0)=r0;
	jump main;

///////////////////   SPORT 0 ISR  //////////////////
sport0_isr:

// use alternate registers for audio data
	 bit set mode1 SRD1H|SRD1L|SRD2H|SRD2L|SRRFL|SRRFH;nop;

r0=astat;
dm(astat_save)=r0;
	 
	m0=10;				//will use post increment
	m1=11;				//5+5+6
	b0=TDM_IN_audio; 	//base address 
	l0=40;	
	r0=-23; //	
	r7=23;


lcntr=10,do sport0_loop1 until lce;
				r1=dm(I0,M0);//get TDM Input audio data
				f1=float r1 by r0;
				dm(I0,M0)=f1;//save audio in float;	//
				//f1=f1*f8;
				f3=dm(I0,M0);//get audio out float
				r1=fix f3 by r7;
			//	r1=0x0;
sport0_loop1:
				dm(I0,M1)=r1;//TDMout

 m0=0;	m1=0;	l0=0;

// Do VUMeter processing
   r4 = vumeter_info;
    ccall(_VUMeterCalc);
// Do Phasemeter Processing. ---no phase in ams81.
// r4 = phmeter_info;
//  ccall(_PhaseMeterCalc);
 
///*	



		
//output speaker/monitor mix and aes outs	
	l1=0;
	b0=audio_in_float; 	//base address of input audio
	b1=output_gain; 	//of gain audio
	b2=audio_out_float;
	f4=dm(output_gain+15); //dim gain mode 3
	
//aes outs first	
lcntr=4,do sport0_loop3 until lce; 
	f3=dm(I0,1);//get audio in float
	f2=dm(I1,1);// gain data 
	f3=f3*f2;
	f3=f3*f4;//dim multiplier
	dm(I2,1)=f3;
	f3=dm(I0,1);//get audio in float
	f3=f3*f2;
	f3=f3*f4;//dim multiplier
	dm(I2,1)=f3;
sport0_loop3: nop;	


//is it mode 3?
				r1=dm(TDM_IN_ctl);
				r1=r1-1;
				r1=r1-1;
				r1=r1-1;//is it mode 3?
				if  ne  jump(not_mode3);
f1=0.5;
f2=dm(audio_in_float+8);
f2=f1*f2;
f3=dm(audio_in_float+9);
f3=f3*f1;
f2=f2+f3;//mono of in 4 for mode 3
f1=dm(output_gain+14); //voice over gain mode 3
f1=f1*f2;
f2=dm(audio_out_float+0);
f2=f1+f2;
dm(audio_out_float+0)=f2;

f2=dm(audio_out_float+1);
f2=f1+f2;
dm(audio_out_float+1)=f2;

f2=dm(audio_out_float+6);
f2=f1+f2;
dm(audio_out_float+6)=f2;

f2=dm(audio_out_float+7);
f2=f1+f2;
dm(audio_out_float+7)=f2;
not_mode3:

//mix out for speakers
	b1=output_gain+16; 	//of gain audio
	b0=audio_in_float; 	//base address of input audio
	f3=0;;f4=0;m0=-12;
	
 lcntr=10,do sport0_loop2 until lce;
				f1=dm(I0,1);//get audio in float
				f2=dm(m0,I1);// gain data 
				f2=f1*f2;
				f3=f3+f2;//left
			//f1=dm(I0,1);//get audio in float
				f2=dm(I1,1);// gain data 
				f2=f1*f2;
sport0_loop2:
				f4=f4+f2;//right
				dm(audio_out_float+8)=f3;
				dm(audio_out_float+9)=f4;
				m0=0;	
//if mode 2 all outputs equal mix.				
				r1=dm(TDM_IN_ctl);
				r1=r1-1;
				r1=r1-1;//is it mode 2?
				if  ne  jump(not_mode2)
				
				;
				f0=dm(output_gain+27);// volume for speakers in mode two
				f5=f3*f0;
				f6=f4*f0;
				dm(audio_out_float+8)=f5;//speaker left
				dm(audio_out_float+9)=f6;//speaker right
				f0=dm(output_gain+0);//fixed or variable output in mode two
				f3=f3*f0;
				f4=f4*f0;
				
				//dm(audio_out_float+0)=f3;
				//dm(audio_out_float+1)=f4;
				//dm(audio_out_float+2)=f3;
				//dm(audio_out_float+3)=f4;
				//dm(audio_out_float+4)=f3;
				//dm(audio_out_float+5)=f4;
				//dm(audio_out_float+6)=f3;
				//dm(audio_out_float+7)=f4;	
				
				f6= dm(audio_in_float+0);
				f6= f6 * f0;
				dm(audio_out_float+0) = f6;
				
				f6= dm(audio_in_float+1);
				f6= f6 * f0;
				dm(audio_out_float+1) = f6;
				
				f6= dm(audio_in_float+2);
				f6= f6 * f0;
				dm(audio_out_float+2) = f6;
				
				f6= dm(audio_in_float+3);
				f6= f6 * f0;
				dm(audio_out_float+3) = f6;
				
				f6= dm(audio_in_float+4);
				f6= f6 * f0;
				dm(audio_out_float+4) = f6;
				
				f6= dm(audio_in_float+5);
				f6= f6 * f0;
				dm(audio_out_float+5) = f6;
				
				r2=0xff;
				r1=dm(TDM_IN_ctl+17);
				r1=r1 and r2;
				if  ne  jump(mon_out);

in4:								
				f6= dm(audio_in_float+6);
				f6= f6 * f0;
				dm(audio_out_float+6) = f6;
				
				f6= dm(audio_in_float+7);
				f6= f6 * f0;
				dm(audio_out_float+7) = f6;
				jump not_mode2;
				
mon_out:
				dm(audio_out_float+6)=f3;
				dm(audio_out_float+7)=f4;	
				jump not_mode2;
					
not_mode2:	

//if mode 4 all outputs equal mix.				
				r1=dm(TDM_IN_ctl);
				r1=r1-1;
				r1=r1-1;
				r1=r1-1;
				r1=r1-1;//is it mode 4?
				if  ne  jump(not_mode4)
				
				;
				;
				
				// added code on August 19, 2006 TC
				//jump(not_input4_output);
				
				r0=8;
				r1=dm(TDM_IN_ctl+18);
				r1=r0 and  r1;
				if  ne  jump(not_input4_output);//if =0, input = 4
				//jump (input4_output);
				
				f0=dm(output_gain+27);   // volume for speakers in mode two
				//f5=dm(audio_in_float+8); // monitor out left
				//f5=dm(audio_out_float+8);
				f6=f0*f3;
				dm(audio_out_float+8)=f6;
				
				//f5=dm(audio_in_float+9); // monitor out right
				//f5=dm(audio_out_float+9);
				f6=f0*f4;
				dm(audio_out_float+9)=f6;
				jump input4_output;
				
not_input4_output:  //end of added code			 // input != 4
				f0=dm(output_gain+27);   // volume for speakers in mode two
				f5=f3*f0;
				f6=f4*f0;
				dm(audio_out_float+8)=f5;
				dm(audio_out_float+9)=f6;
				
				
				
				r0=3;
				r1=dm(TDM_IN_ctl+18);
				r1=r0 and  r1;
				if  eq  jump(not_mode4);//jump if not in solo mode
				f0=dm(output_gain+0);//fixed or variable output in mode two
				f3=f3*f0;
				f4=f4*f0;
				
				dm(audio_out_float+0)=f3;
				dm(audio_out_float+1)=f4;
				f3=0.0;
				dm(audio_out_float+2)=f3;
				dm(audio_out_float+3)=f3;
				dm(audio_out_float+4)=f3;
				dm(audio_out_float+5)=f3;
				dm(audio_out_float+6)=f3;
				dm(audio_out_float+7)=f3;	
				jump (not_mode4);
				
input4_output:
				r0=3;
				r1=dm(TDM_IN_ctl+18);
				r1=r0 and  r1;
				if  eq  jump(not_mode4);//jump if not in solo mode
				//f0=dm(output_gain+0);//fixed or variable output in mode two
				//f3=f3*f0;
				//f4=f4*f0;
				
				dm(audio_out_float+0)=f3;
				dm(audio_out_float+1)=f4;
				f3=0.0;
				dm(audio_out_float+2)=f3;
				dm(audio_out_float+3)=f3;
				dm(audio_out_float+4)=f3;
				dm(audio_out_float+5)=f3;
				dm(audio_out_float+6)=f3;
				dm(audio_out_float+7)=f3;	
not_mode4:	
		
				r1=dm(TDM_IN_ctl);
				r1=r1-1;
				r1=r1-1;
				r1=r1-1;
				r1=r1-1;
				r1=r1-1;
				r1=r1-1;//is it mode 6?
				if  ne  jump(not_mode6);
				
				//r1=dm(TDM_IN_ctl+1);
				//r1=r1-1;
				//if ne jump(not_mode6);  // is preset D active?
				
				f3=0.5;
				f4=dm(output_gain+0);
				
				r1=dm(TDM_IN_ctl+2);    // which audio monitor is active?
				r1=r1-1;
				if eq jump(mix_ch12);
				r1=r1-1;
				if eq jump(mix_ch34);
				r1=r1-1;
				if eq jump(mix_ch56);
				r1=r1-1;
				if eq jump(mix_ch78);
				jump mix_presetD;
				//jump mix_ch12;

///////////////////////////////////////////////////////////////
					
mix_ch12:
				f1=dm(audio_in_float+0);  //left
				f2=dm(audio_in_float+1);  //right
				
				r9=dm(TDM_IN_ctl+3);
				r9=r9-1;
				if ne jump(not_left12);  // is it left only
				
				f1=f1*f4;
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
								
				//f1=f1*f3;
				//f2=f2*f3;
				
				//f1=f1+f2;	//sum of 1 and 2
				//f1=f1*f4;	//mix of ch12 with output gain
				
				jump mix_presetD;

not_left12:
				r9=r9-1;
				if ne jump(not_right12);	// is it right only
				
				//f1=f1+f2;	//sum of 1 and 2
				//f1=f1*f4;	//mix of ch12 with output gain
				f1=f2*f4;
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				//f2=f2*f3;
				f1=f2;
				jump mix_presetD;

not_right12:
				r9=r9-1;
				if ne jump(not_left_and_right12);	// is it left and right
				
								
				f1=f1*f4;
				f2=f2*f4;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				f1=f1*f3;
				f2=f2*f3;
				f1=f1+f2;	//sum of 1 and 2
				jump mix_presetD;

not_left_and_right12:
				r9=r9-1;
				if ne jump(mix_presetD);	// is it left plus right
				
				f1=f1*f3;
				f2=f2*f3;
				f1=f1+f2;	//sum of 1 and 2
				f1=f1*f4;	//mix of ch12 with output gain
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				jump mix_presetD;

////////////////////////////////////////////////////////////////////////				
mix_ch34:
				f1=dm(audio_in_float+2);  //left
				f2=dm(audio_in_float+3);  //right
				
				r9=dm(TDM_IN_ctl+3);
				r9=r9-1;
				if ne jump(not_left34);  // is it left only
				
				f1=f1*f4;
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
								
				//f1=f1*f3;
				//f2=f2*f3;
				
				//f1=f1+f2;	//sum of 1 and 2
				//f1=f1*f4;	//mix of ch12 with output gain
				
				jump mix_presetD;

not_left34:
				r9=r9-1;
				if ne jump(not_right34);	// is it right only
				
				//f1=f1+f2;	//sum of 1 and 2
				//f1=f1*f4;	//mix of ch12 with output gain
				f1=f2*f4;
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				//f2=f2*f3;
				f1=f2;
				jump mix_presetD;

not_right34:
				r9=r9-1;
				if ne jump(not_left_and_right34);	// is it left and right
				
								
				f1=f1*f4;
				f2=f2*f4;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				f1=f1*f3;
				f2=f2*f3;
				f1=f1+f2;	//sum of 1 and 2
				jump mix_presetD;

not_left_and_right34:
				r9=r9-1;
				if ne jump(mix_presetD);	// is it left plus right
				
				f1=f1*f3;
				f2=f2*f3;
				f1=f1+f2;	//sum of 1 and 2
				f1=f1*f4;	//mix of ch12 with output gain
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				jump mix_presetD;

/////////////////////////////////////////////////////////////////////////
mix_ch56:
				f1=dm(audio_in_float+4);
				f2=dm(audio_in_float+5);
				
				r9=dm(TDM_IN_ctl+3);
				r9=r9-1;
				if ne jump(not_left56);  // is it left only
				
				f1=f1*f4;
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
								
				//f1=f1*f3;
				//f2=f2*f3;
				
				//f1=f1+f2;	//sum of 1 and 2
				//f1=f1*f4;	//mix of ch12 with output gain
				
				jump mix_presetD;

not_left56:
				r9=r9-1;
				if ne jump(not_right56);	// is it right only
				
				//f1=f1+f2;	//sum of 1 and 2
				//f1=f1*f4;	//mix of ch12 with output gain
				f1=f2*f4;
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				//f2=f2*f3;
				f1=f2;
				jump mix_presetD;

not_right56:
				r9=r9-1;
				if ne jump(not_left_and_right56);	// is it left and right
				
								
				f1=f1*f4;
				f2=f2*f4;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				f1=f1*f3;
				f2=f2*f3;
				f1=f1+f2;	//sum of 1 and 2
				jump mix_presetD;

not_left_and_right56:
				r9=r9-1;
				if ne jump(mix_presetD);	// is it left plus right
				
				f1=f1*f3;
				f2=f2*f3;
				f1=f1+f2;	//sum of 1 and 2
				f1=f1*f4;	//mix of ch12 with output gain
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				jump mix_presetD;

//////////////////////////////////////////////////////////////////////////				
				
mix_ch78:
				f1=dm(audio_in_float+6);
				f2=dm(audio_in_float+7);
				
				r9=dm(TDM_IN_ctl+3);
				r9=r9-1;
				if ne jump(not_left78);  // is it left only
				
				f1=f1*f4;
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
								
				//f1=f1*f3;
				//f2=f2*f3;
				
				//f1=f1+f2;	//sum of 1 and 2
				//f1=f1*f4;	//mix of ch12 with output gain
				
				jump mix_presetD;

not_left78:
				r9=r9-1;
				if ne jump(not_right78);	// is it right only
				
				//f1=f1+f2;	//sum of 1 and 2
				//f1=f1*f4;	//mix of ch12 with output gain
				f1=f2*f4;
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				//f2=f2*f3;
				f1=f2;
				jump mix_presetD;

not_right78:
				r9=r9-1;
				if ne jump(not_left_and_right78);	// is it left and right
				
								
				f1=f1*f4;
				f2=f2*f4;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				f1=f1*f3;
				f2=f2*f3;
				f1=f1+f2;	//sum of 1 and 2
				jump mix_presetD;

not_left_and_right78:
				r9=r9-1;
				if ne jump(mix_presetD);	// is it left plus right
				
				f1=f1*f3;
				f2=f2*f3;
				f1=f1+f2;	//sum of 1 and 2
				f1=f1*f4;	//mix of ch12 with output gain
				f2=f1;
				
				r8=dm(TDM_IN_ctl+1);
				r8=r8-1;
				if ne jump(not_mix_presetD);  // is preset D active?
				
				jump mix_presetD;

//////////////////////////////////////////////////////////////////
not_mix_presetD:
				dm(audio_out_float+0)=f1;
				dm(audio_out_float+1)=f2;
				f1=0.0;
				dm(audio_out_float+2)=f1;
				dm(audio_out_float+3)=f1;
				dm(audio_out_float+4)=f1;
				dm(audio_out_float+5)=f1;
				dm(audio_out_float+6)=f1;
				dm(audio_out_float+7)=f1;
				
				jump not_mode6;				
//////////////////////////////////////////////////////////////////				
mix_presetD:								
				f5=dm(audio_in_float+6);
				f5=f5*f3;
				f2=dm(audio_in_float+7);
				f2=f2*f3;
				f2=f5+f2;	//sum of 7 and 8
				f2=f2*f4; 	//mix of ch78 with output gain
				
				dm(audio_out_float+0)=f1;
				dm(audio_out_float+1)=f2;
				f1=0.0;
				dm(audio_out_float+2)=f1;
				dm(audio_out_float+3)=f1;
				dm(audio_out_float+4)=f1;
				dm(audio_out_float+5)=f1;
				dm(audio_out_float+6)=f1;
				dm(audio_out_float+7)=f1;
				
				
not_mode6:
		
	call translate_meter_results;
//	call shifter;
	 r0=dm(astat_save);
astat=r0;
	rti (db);
bit clr mode1 SRD1H|SRD1L|SRD2H|SRD2L|SRRFL|SRRFH;nop; //restore registers 
	nop;

///////////////////   SPORT 1 ISR  ////////////////////////
.global sport1_isr;
sport1_isr:
	rti;
		
//////////////////////////////////////////////	
translate_meter_results:
r1=vu_data;//table base address
r2=vu_data2;//table base address

b0=vu_results;l0=10;
b1=shift_data+1;l1=24;
b3=pk_results;
m2=2;
lcntr=8,do trans_loop1 until lce;
				r0=dm(I0,1);//vu results
				//r0=0x28;
				r0=r1+r0;
				b2=r0;
				r0=dm(i2,0);//vu data barlower 32 leds
				
				r3=dm(I3,0);//pk results
				r4=26;
				r4=r4-r3;
				if ge jump skip_peak;//lower to upper shift data transition
		
				r3=r1+r3;
				b2=r3;
				r3=dm(i2,0);//vu data bar
				r4=lshift r3 by 1;
				r3=r4 xor r3;
				r0=r3 or r0;
skip_peak:				dm(i1,1)=r0; 
				
				
				r0=dm(-1,I0);//vu results
				r0=r2+r0;
				b2=r0;
				r0=dm(i2,0);//vu data bar upper leds
				
				
				
				r3=dm(I3,1);//pk results
				r3=r2+r3;
				b2=r3;
				r3=dm(i2,0);//vu data bar
				r4=lshift r3 by 1;
				r3=r4 xor r3;
				r0=r3 or r0;
trans_loop1:	dm(i1,m2)=r0;
  
m2=0;
/*	r0=sel_1;
	r1=dm(shift_data);
	r1=r1 or r0;
	dm(shift_data)=r1;
	
	r0=sel_2;
	r1=dm(shift_data+1);
	r1=r1 or r0;
	dm(shift_data+1)=r1;
	
	r0=sel_3;
	r1=dm(shift_data+2);
	r1=r1 or r0;
	dm(shift_data+2)=r1;
	
	r0=sel_4;
	r1=dm(shift_data+3);
	r1=r1 or r0;
	dm(shift_data+3)=r1;
*/
		rts (db);
		l0=0;
		l1=0;
		
		
///////////////////////////////////////////////////////////
// refresh display flag 0 is data
// 	bit clr astat FLG3|FLG2|FLG1|FLG0;	//preset to 0
shifter:

//	ustat2=r15;
	
	bit tst ustat2 b#00000000000000000000000000000001;			//is it mux time?
	if not tf  rts;
	bit clr ustat2 b#00000000000000000000000000000001;	
	bit set astat FLG3;	//oe=1 display off

	//strobe in 0 blanking data
		bit set astat FLG2;	//strobe=1
		nop;nop;nop;nop;nop;
		bit clr astat FLG2;	//strobe=0
	
		r0=0;
		r1=0;
			
		r1=dm(mux_count);
		r0= 0x0007;		   	// April 24, 09	- added mask to prevent mux_count saturation
		r1=r1 and r0;		// April 24, 09 - added line
		
		r1=r1+1;
		dm(mux_count)=r1;
		r0=b#00000000000000000000000000000111;
		r1=r1 and r0;
		r0=3;
		r1=r1*r0(uui);// calculate offset
		
		r0=shift_data+2;
		r0=r0+r1;
		i4=r0;
		//m4=1;
//bar 32 - 45 first		
		
		r0=dm(i4,-1);
		r1=0;
		
lcntr=16,do shifter1 until lce;
		bit clr astat FLG0|FLG1;//assume 0 data and clock=0
		btst r0 by r1;
		if  sz  jump(pc,2);	
		bit set astat FLG0;	//data=1 
		bit set astat FLG1;	//clock=1
shifter1:	r1=r1+1;	//increment pointer

//bar 0 to 31 2nd
		r0=dm(i4,-1);
	
		r1=0;
lcntr=32,do shifter2 until lce;
		bit clr astat FLG0|FLG1;//assume 0 data and clock=0
		btst r0 by r1;
		if  sz  jump(pc,2);	
		bit set astat FLG0;	//data=1 
		bit set astat FLG1;	//clock=1
shifter2:	r1=r1+1;	//increment pointer


//sel data 3rd
		r0=dm(i4,-1);
		r1=0;
lcntr=16,do shifter3 until lce;
		bit clr astat FLG0|FLG1;//assume 0 data and clock=0
		btst r0 by r1;
		if  sz  jump(pc,2);	
		bit set astat FLG0;	//data=1 
		bit set astat FLG1;	//clock=1
shifter3:	r1=r1+1;	//increment pointer

//m4=0;
		bit set astat FLG3;	//oe=1 display off
		nop;nop;nop;nop;
		bit set astat FLG2;	//strobe=1
		nop;nop;nop;nop;nop;
		bit clr astat FLG2;	//strobe=0
		
			//0 fill for blanking
		
		lcntr=64,do shifter4 until lce;
		bit clr astat FLG0|FLG1;//assume 0 data and clock=0
		nop;
		bit set astat FLG1;	//clock=1
		shifter4:	r1=r1+1;	//increment pointer
			
		

		
		
		rts(db);
			nop;///bit clr astat FLG2;	//strobe=0
	bit clr astat FLG3;	//oe=0 display on	


