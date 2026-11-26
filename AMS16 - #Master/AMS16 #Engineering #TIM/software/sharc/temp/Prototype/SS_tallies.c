void  SS_tallies (void) ;
extern unsigned short ss_results;
extern unsigned long pb_data_in;
unsigned long pbdata[6];
unsigned long pb_ack[6];
unsigned long temp1={0};
void SS_tallies(void)
{
   //	RLM24-1#1
	//	(32,16,8,4,2,1)bit map

static unsigned long temp2={0};
static unsigned long temp3={0};

//	pb_ack[0]=0xf00 & pb_data_in>>6 | pb_ack[0];
//	pb_ack[1]=(0xf0 & pb_data_in>>2 )| pb_ack[1];
	pb_ack[2]=(0xf & pb_data_in)<<2 | pb_ack[2];
	
	
//	asm("r0=dm(_pb_ack+2);r1=dm(_temp1); r0=r0 or r1; dm(_pb_ack+2)=r0;");
//	pb_ack[2]=temp1;
	
    pbdata[0]=((*(&ss_results)&1)<<2)//pb sw9L
   				| ((*(&ss_results+1)&1)<<2)//pb sw9r
   				|	 ((*(&ss_results+4)&1)<<3)//pb sw11
    			|		((*(&ss_results+5)&1)<<3)//pb sw11
    			|	 ((*(&ss_results+2)&1)<<4)//pb sw10
    			|		((*(&ss_results+3)&1)<<4)//pb sw10
    		    |	 ((*(&ss_results+6)&1)<<5)//pb sw12
    			|		((*(&ss_results+7)&1)<<5);//pb sw12
    
    pbdata[1]=((*(&ss_results+8)&1)<<2)//pb sw5l
   				| ((*(&ss_results+9)&1)<<2)//pb sw5r
   				|	 ((*(&ss_results+12)&1)<<3)//pb sw7
    			|		((*(&ss_results+13)&1)<<3)//pb sw7
    			|	 ((*(&ss_results+10)&1)<<4)//pb sw6
    			|		((*(&ss_results+11)&1)<<4)//pb sw6
    		    |	 ((*(&ss_results+14)&1)<<5)//pb sw8
    			|		((*(&ss_results+15)&1)<<5);//pb sw8
   
    pbdata[2]=((*(&ss_results+16)&1)<<2)//pb sw1
   				| ((*(&ss_results+17)&1)<<2)//pb sw1
   				|	 ((*(&ss_results+18)&1)<<3)//pb sw3
    			|		((*(&ss_results+19)&1)<<3)//pb sw3
    			|	 ((*(&ss_results+20)&1)<<4)//pb sw2
    			|		((*(&ss_results+21)&1)<<4)//pb sw2
    		    |	 ((*(&ss_results+22)&1)<<5)//pb sw4
    			|		((*(&ss_results+23)&1)<<5);//pb sw4
    
 	//	RLM24-1#2		
     pbdata[3]=((*(&ss_results+0+24)&1)<<2)//pb sw21L
   				| ((*(&ss_results+1+24)&1)<<2)//pb sw21r
   				|	 ((*(&ss_results+4+24)&1)<<3)//pb sw23
    			|		((*(&ss_results+5+24)&1)<<3)//pb sw23
    			|	 ((*(&ss_results+2+24)&1)<<4)//pb sw22
    			|		((*(&ss_results+3+24)&1)<<4)//pb sw22
    		    |	 ((*(&ss_results+6+24)&1)<<5)//pb sw24
    			|		((*(&ss_results+7+24)&1)<<5);//pb sw24
    
    pbdata[4]=((*(&ss_results+8+24)&1)<<2)//pb sw17l
   				| ((*(&ss_results+9+24)&1)<<2)//pb sw17r
   				|	 ((*(&ss_results+12+24)&1)<<3)//pb sw19
    			|		((*(&ss_results+13+24)&1)<<3)//pb sw19
    			|	 ((*(&ss_results+10+24)&1)<<4)//pb sw18
    			|		((*(&ss_results+11+24)&1)<<4)//pb sw18
    		    |	 ((*(&ss_results+14+24)&1)<<5)//pb sw20
    			|		((*(&ss_results+15+24)&1)<<5);//pb sw20
   
    pbdata[5]=((*(&ss_results+16+24)&1)<<2)//pb sw13
   				| ((*(&ss_results+17+24)&1)<<2)//pb sw13
   				|	 ((*(&ss_results+18+24)&1)<<3)//pb sw16
    			|		((*(&ss_results+19+24)&1)<<3)//pb sw16
    			|	 ((*(&ss_results+20+24)&1)<<4)//pb sw14
    			|		((*(&ss_results+21+24)&1)<<4)//pb sw14
    		    |	 ((*(&ss_results+22+24)&1)<<5)//pb sw16
    			|		((*(&ss_results+23+24)&1)<<5);//pb sw16			
    			
    	   			
    
}
