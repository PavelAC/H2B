/*
 * regpred.c - branch predictor routines
 *
 * This file is a part of the SimpleScalar tool suite written by
 * Todd M. Austin as a part of the Multiscalar Research Project.
 *  
 * The tool suite is currently maintained by Doug Burger and Todd M. Austin.
 * 
 * Copyright (C) 1994, 1995, 1996, 1997, 1998 by Todd M. Austin
 *
 * This source file is distributed "as is" in the hope that it will be
 * useful.  The tool set comes with no warranty, and no author or
 * distributor accepts any responsibility for the consequences of its
 * use. 
 * 
 * Everyone is granted permission to copy, modify and redistribute
 * this tool set under the following conditions:
 * 
 *    This source code is distributed for non-commercial use only. 
 *    Please contact the maintainer for restrictions applying to 
 *    commercial use.
 *
 *    Permission is granted to anyone to make or distribute copies
 *    of this source code, either as received or modified, in any
 *    medium, provided that all copyright notices, permission and
 *    nonwarranty notices are preserved, and that the distributor
 *    grants the recipient permission for further redistribution as
 *    permitted by this document.
 *
 *    Permission is granted to distribute this file in compiled
 *    or executable form under the same conditions that apply for
 *    source code, provided that either:
 *
 *    A. it is accompanied by the corresponding machine-readable
 *       source code,
 *    B. it is accompanied by a written offer, with no time limit,
 *       to give anyone a machine-readable copy of the corresponding
 *       source code in return for reimbursement of the cost of
 *       distribution.  This written offer must permit verbatim
 *       duplication by anyone, or
 *    C. it is distributed by someone who received only the
 *       executable form, and is accompanied by a copy of the
 *       written offer of source code that they received concurrently.
 *
 * In other words, you are welcome to use, share and improve this
 * source file.  You are forbidden to forbid anyone else to use, share
 * and improve what you give them.
 *
 * INTERNET: dburger@cs.wisc.edu
 * US Mail:  1210 W. Dayton Street, Madison, WI 53706
 *
 * $Id: bpred.c,v 1.1.1.1 2000/05/26 15:18:57 taustin Exp $
 *
 * $Log: bpred.c,v $
 * Revision 1.1.1.1  2000/05/26 15:18:57  taustin
 * SimpleScalar Tool Set
 *
 *
 * Revision 1.4  1998/08/27 07:56:23  taustin
 * implemented host interface description in host.h
 * return address stack (RAS) performance stats improved
 * explicit BTB sizing option added to branch predictors, use
 *       "-btb" option to configure BTB
 * added target configuration parameters to control branch
 *       predictor indexing
 * L2 index computation is more "compatible" to McFarling's
 *       verison of it, i.e., if the PC xor address component is only
 *       part of the index, take the lower order address bits for the
 *       other part of the index, rather than the higher order ones
 * return address stack (RAS) bug fixed (improves pred perf)
 *
 * Revision 1.1.1.1  1997/05/22 00:33:18  aklauser
 *
 * Revision 1.11  1997/05/01 20:23:00  skadron
 * BTB bug fixes; jumps no longer update direction state; non-taken
 *    branches non longer update BTB
 *
 * Revision 1.10  1997/05/01 00:05:42  skadron
 * Separated BTB from direction-predictor
 *
 * Revision 1.9  1997/04/30  01:42:42  skadron
 * 1. Not aggressively returning the BTB target regardless of hit on jump's,
 *    but instead returning just "taken" when it's a BTB miss yields an
 *    apparent epsilon performance improvement for cc1 and perl.
 * 2. Bug fix: if no retstack, treat return's as any other jump
 *
 * Revision 1.8  1997/04/29  23:50:33  skadron
 * Added r31 info to distinguish between return-JRs and other JRs for bpred
 *
 * Revision 1.7  1997/04/29  22:53:04  skadron
 * Hopefully bpred is now right: bpred now allocates entries only for
 *    branches; on a BTB miss it still returns a direction; and it uses a
 *    return-address stack.  Returns are not yet distinguished among JR's
 *
 * Revision 1.6  1997/04/28  17:37:02  skadron
 * Bpred now allocates entries for any instruction instead of only
 *    branches; also added return-address stack
 *
 * Revision 1.5  1997/04/24  16:57:21  skadron
 * Bpred used to return no prediction if the indexing branch didn't match
 *    in the BTB.  Now it can predict a direction even on a BTB address
 *    conflict
 *
 * Revision 1.4  1997/03/27  16:31:52  skadron
 * Fixed bug: sim-outorder calls bpred_after_priming(), even if no bpred
 *    exists.  Now we check for a null ptr.
 *
 * Revision 1.3  1997/03/25  16:16:33  skadron
 * Statistics now take account of priming: statistics report only
 *    post-prime info.
 *
 * Revision 1.2  1997/02/24  18:02:41  skadron
 * Fixed output format of a formula stat
 *
 * Revision 1.1  1997/02/16  22:23:54  skadron
 * Initial revision
 *
 *
 */

#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <assert.h>

#include "host.h"
#include "misc.h"
#include "machine.h"
//#include "bpred.h"
#include "regpred.h"

/* turn this on to enable the SimpleScalar 2.0 RAS bug */
/* #define RAS_BUG_COMPATIBLE */

/* counter for load value locality */
static counter_t loadValueLocality = 0;

/* Total number of correctly predicted loads */
static counter_t valuePrediction = 0;

/* Total number of correctly predicted register's values using neural network */
static counter_t neuralValuePrediction = 0;

/* Total number of predicted register's values using neural network */
static counter_t NeuralTotalPrediction = 0;

/* Total number of loads classified as predictable */
static counter_t classifiedPred = 0;

/* Total number of loads classified as unpredictable */
static counter_t classifiedUnpred = 0;

/* Total number of correctly classified predictable loads */
static counter_t predictable = 0;

/* Total number of correctly classified unpredictable loads */
static counter_t unpredictable = 0;

/*hybrid neural*/
int last_value[500];
int lvalue;
int stride[500];
int svalue;
int context[500];
int cvalue;
int ct_last_value = 0;
int ct_stride = 0;
int ct_context = 0;
int m1;
int m2;
int m3;;
int state_lv[32];
int state_stride[32];
int state_context[32];

  int nInputLayerNeurons= 9;
  int nHiddenLayerNeurons= 10; 
  int nOutputLayerNeurons= 3;
  float neth[500];
  float whin[500][500];
  float bhin[500]; 
  float hidd[500]; 
  float neto[500]; 
  float wohi[500][500];
  float bohi[500]; 
  float deltaout[500];
  float deltain[500];
  float learningRate = 0.3;
  FILE *input, *output, * Weights;	
  int in[500];
  float out[3];	
  int tp[3];

void initializare()
{
	int i;
	for(i = 0; i<32; i++)
	{
		state_lv[i] = 0;
		state_stride[i] = 0;
		state_context[i] = 0;
	}
}

void generateRandomWeights()
  {
   int j, k;
   Weights = fopen("RandomWeights.txt","w");   
   for(j=0; j<nHiddenLayerNeurons; j++)
    {
      bhin[j] =  ((rand() % 4000)*1.0)/10000.0 + 0.3; 
      fprintf(Weights, "%f\t", bhin[j]);	
      for(k=0; k<nInputLayerNeurons; k++)
      {
	  whin[j][k] = ((rand() % 4000)*1.0)/10000.0 + 0.3; 
	  fprintf(Weights, "%f\t", whin[j][k]);
      }
    }
    for(j=0; j<nOutputLayerNeurons; j++)
    {
      bohi[j] = ((rand() % 4000)*1.0)/10000.0 + 0.3;
      fprintf(Weights, "%f\t", bohi[j]);	
      for(k=0; k<nHiddenLayerNeurons; k++) 
      {
	 wohi[j][k] = ((rand() % 4000)*1.0)/10000.0 + 0.3;
	 fprintf(Weights, "%f\t", wohi[j][k]);
      }
    }
    fclose(Weights);
}
   
void saveWeights(){
   int j, k;
   Weights = fopen("Weights.txt","w");   
   for(j=0; j<nHiddenLayerNeurons; j++)
    {
      fprintf(Weights, "%f\t", bhin[j]);	
      for(k=0; k<nInputLayerNeurons; k++)
      	fprintf(Weights, "%f\t", whin[j][k]);
    }
    for(j=0; j<nOutputLayerNeurons; j++)
    {
      fprintf(Weights, "%f\t", bohi[j]);	
      for(k=0; k<nHiddenLayerNeurons; k++) 
      	fprintf(Weights, "%f\t", wohi[j][k]);
    }
    fclose(Weights);
}

void loadWeights(){
   int j, k;
   Weights = fopen("Weights.txt","w");   
   for(j=0; j<nHiddenLayerNeurons; j++)
    {
      fscanf(Weights, "%f\t", &bhin[j]);	
      for(k=0; k<nInputLayerNeurons; k++)
      	fscanf(Weights, "%f\t", &whin[j][k]);
    }
    for(j=0; j<nOutputLayerNeurons; j++)
    {
      fscanf(Weights, "%f\t", &bohi[j]);	
      for(k=0; k<nHiddenLayerNeurons; k++) 
      	fscanf(Weights, "%f\t", &wohi[j][k]);
    }
    fclose(Weights);
}

double F(double val)
  {
    return 1/(1 + exp(-1 * val));
  }

double dF(double val)
  {
    return F(val)*(1 - F(val));
  }

double F1(double val)
  {
    return (1 - exp(-1 * val))/(1 + exp(-1 * val));
  }

double dF1(double val)
  {
    return (1 - (F(val)*F(val)))/2;
  }

void forward(int in[], float out[])
  {
    int j,l;

    for(j=0; j<nHiddenLayerNeurons; j++)
    {
      neth[j] = bhin[j]; 
      for(l=0; l<nInputLayerNeurons; l++)
	neth[j] += whin[j][l] * in[l];
      hidd[j] = F(neth[j]);
    }

    for(j=0; j<nOutputLayerNeurons; j++)
    {
      neto[j] = bohi[j];
      for(l=0; l<nHiddenLayerNeurons; l++)
	neto[j] += wohi[j][l] * hidd[l];
      out[j] = F(neto[j]);
    }
  }

void backward(int tp[], int in[], float out[])
  {

    double deltaout[32];
    double deltain[32];
    int j,k,l;
    for(j=0; j<nOutputLayerNeurons; j++)
      for(l=0; l<nHiddenLayerNeurons; l++)
      {
	deltaout[j] = (tp[j] - out[j])  * dF(neto[j]);
	wohi[j][l] += learningRate*deltaout[j]*hidd[l];
        bohi[j] += learningRate*deltaout[j];
      }
    for(j=0; j<nHiddenLayerNeurons; j++)
      for(l=0; l<nInputLayerNeurons; l++)
      {
        deltain[j] = 0;
        for(k=0; k<nOutputLayerNeurons; k++)
          deltain[j] += deltaout[k]*wohi[k][j]*dF(neth[j]);
        whin[j][l] += learningRate*deltain[j]*in[l];
        bhin[j] += learningRate*deltain[j];
      }
  }

int maxim(int v[], int k)
   {
	int i;
	int ct = 0;
	for(i = 0; i < k; i++)
		if(v[i] == 1) ct ++;
	return ct;
   }

addrList pushAddress(addrList p, md_addr_t addr, sword_t value)
{
  addrList q;
  valueList r;
  q=(addrList)malloc(sizeof(struct location));
  q->addr=addr;
  q->nextAddress=p;
  r=(valueList)malloc(sizeof(struct element));
  r->value=value;
  r->nextValue = NULL;
  q->values = r;
  return q;
}

void pushValue(addrList p, sword_t value)
{
  valueList q;
  q=(valueList)malloc(sizeof(struct element));
  q->value=value;
  q->nextValue=p->values;
  p->values=q;
}

int foundValue(addrList l, sword_t value, int history, int distinct)
{
  int found = 0;
  int i;
  valueList q = l->values;	
  valueList p = q->nextValue;
  if(q->value == value)
  {
	  found = 1;
	  loadValueLocality ++;
  }
  else if(history == 1)
  {
	  if(q != NULL)
	  {
		l->values = NULL;
		free(q);
	  }
  }
  for(i=1; i<history; i++)
  {
	  if( (p == NULL) || (found && distinct) )
	  {
		// the value always must be added to the list of not distinct values
		if(!distinct)
			found = 0;
		break;
	  }
	  if(p->value == value)
	  {
	    if(!found)
	        loadValueLocality ++;
		found = 1;
		if(distinct){
			// the value is moved to the first position in the list of distinct values
			q->nextValue = p->nextValue;
			p->nextValue = l->values;
			l->values = p;
			break;
		}
	  }
	  if(i == history-1)
	  {
	    q->nextValue = NULL;
	    free(p);
		// the value always must be added to the list of not distinct values
		if(!distinct)
			found = 0;
	  }
	  p=p->nextValue;
	  q=q->nextValue;
  }
  return found;
}


int foundAddress(addrList l, md_addr_t addr, sword_t value, int history, int distinct)
{

  addrList p = l;
  int found = 0;
  while(p!=NULL)
  {
	if(p->addr == addr)
	{
	  found = 1;
	  if(!foundValue(p, value, history, distinct))
		pushValue(p, value);
	  break;
	}
    p=p->nextAddress;
  }
  return found;
}	

LVPTaddrList pushLVPTAddress(LVPTaddrList p, md_addr_t addr)
{
  LVPTaddrList q;
  q=(LVPTaddrList)malloc(sizeof(struct LVPTlocation));
  q->addr=addr;
  q->nextAddress=p;
  q->values = NULL;
  q->automat = 0;
  return q;
}

void insertLVPTValue(LVPTaddrList ad, sword_t value, int history, int contextual)
{
  int i;
  LVPTvalueList q = ad->values;	
  LVPTvalueList p;
  LVPTvalueList newValue;
  if(!contextual || contextual == 2)	// stride or hybrid predictor
  {
	  if(ad->values != NULL)
	  {
		ad->stride[1] = ad->stride[0];
		ad->stride[0] = value - q->value;
	  }
  }
  if(history == 1)
  {
	  if(ad->values != NULL)
	  {
			q->value = value;
			return;	
	  }
  } 
  else if(q != NULL)
  {
	p = q->nextValue;
    for(i=1; i<history; i++)
	{
	  if(p == NULL) break;
	  if(i == history-1)
	  {
	    q->nextValue = NULL;
	    free(p);
		break;
	  }
	  p=p->nextValue;
	  q=q->nextValue;
	}
  }	
  newValue=(LVPTvalueList)malloc(sizeof(struct LVPTelement));
  newValue->value=value;
  newValue->nextValue=ad->values;
  ad->values=newValue;  	
}

sword_t maxValue(LVPTvalueList p)
{
	LVPTvalueList q = p;
	int maximumCount = p->count;
	sword_t maximumValue = p->value;
	while(q != NULL)
	{
		if(q->count > maximumCount)
		{
			maximumCount = q->count;
			maximumValue = q->value;
		}
		q = q->nextValue;
	}
	return maximumValue;
}

sword_t predictStride(LVPTaddrList p, int history, int contextual, int pattern)
{
	LVPTvalueList q = p->values;
	if(!contextual && p->stride[0] == p->stride[1])
		return q->value + p->stride[0];
	return p->values->value;	// the last value
}

sword_t predictLastValue(LVPTaddrList p, int history, int contextual, int pattern)
{
	LVPTvalueList q = p->values;
	if(q != NULL)	
		return q->value;
	return 0;
}

sword_t predictContextual(LVPTaddrList p, int history, int contextual, int pattern)
{
	int i,j;
	LVPTvalueList q = p->values;
	if(history>1 && q != NULL)	// contextual or hybrid prediction
	{
		int currentPattern = pattern;
		while(currentPattern > 0)
		{
			LVPTvalueList patternValueList = NULL;
			for(i=0; i<history-currentPattern; i++)
			{
				LVPTvalueList k;
				LVPTvalueList patternValues;
				int isPattern;
				if(q == NULL)
					break;
				k = q->nextValue;
				patternValues = p->values;
				isPattern = 1;
				for(j=0; j<currentPattern; j++)
				{
					if(k != NULL && patternValues != NULL)
					{
						if(k->value != patternValues->value)
						{
							isPattern = 0;
							break;
						}
					}
					else 
					{
						isPattern = 0;
						break;					
					}
					k = k->nextValue;
					patternValues = patternValues->nextValue;
				}
				if(isPattern)
				{
					LVPTvalueList newValue;
					if(patternValueList == NULL)	// insert the value
					{
						newValue=(LVPTvalueList)malloc(sizeof(struct LVPTelement));
						newValue->value = q->value; // the value which follows the pattern
						newValue->count = 1;
						newValue->nextValue = patternValueList;
						patternValueList = newValue;
					}
					else
					{
						int found = 0;
						LVPTvalueList temp = patternValueList;
						while(temp != NULL)
						{
							if(temp->value == q->value)
							{
								temp->count++;
								found = 1;
								break;
							}
							temp = temp->nextValue;
						}
						if(!found)	// insert the value
						{
							newValue=(LVPTvalueList)malloc(sizeof(struct LVPTelement));
							newValue->value = q->value; // the value which follows the pattern
							newValue->count = 1;
							newValue->nextValue = patternValueList;
							patternValueList = newValue;
						}
					}
				}
				q = q->nextValue;
			}
			if(patternValueList != NULL)
				return maxValue(patternValueList);	// contextual prediction
			currentPattern--;
		}
		return p->values->value;	// the last value
	}
	return p->values->value;	// the last value
}


sword_t predictHisteresisHibrid(LVPTaddrList p, int history, int contextual, int pattern)
{
	int i,j;
	LVPTvalueList q = p->values;
	if(contextual && history>1 && q != NULL)	// contextual or hybrid prediction
	{
		int currentPattern = pattern;
		while(currentPattern > 0)
		{
			LVPTvalueList patternValueList = NULL;
			for(i=0; i<history-currentPattern; i++)
			{
				LVPTvalueList k;
				LVPTvalueList patternValues;
				int isPattern;
				if(q == NULL)
					break;
				k = q->nextValue;
				patternValues = p->values;
				isPattern = 1;
				for(j=0; j<currentPattern; j++)
				{
					if(k != NULL && patternValues != NULL)
					{
						if(k->value != patternValues->value)
						{
							isPattern = 0;
							break;
						}
					}
					else 
					{
						isPattern = 0;
						break;					
					}
					k = k->nextValue;
					patternValues = patternValues->nextValue;
				}
				if(isPattern)
				{
					LVPTvalueList newValue;
					if(patternValueList == NULL)	// insert the value
					{
						newValue=(LVPTvalueList)malloc(sizeof(struct LVPTelement));
						newValue->value = q->value; // the value which follows the pattern
						newValue->count = 1;
						newValue->nextValue = patternValueList;
						patternValueList = newValue;
					}
					else
					{
						int found = 0;
						LVPTvalueList temp = patternValueList;
						while(temp != NULL)
						{
							if(temp->value == q->value)
							{
								temp->count++;
								found = 1;
								break;
							}
							temp = temp->nextValue;
						}
						if(!found)	// insert the value
						{
							newValue=(LVPTvalueList)malloc(sizeof(struct LVPTelement));
							newValue->value = q->value; // the value which follows the pattern
							newValue->count = 1;
							newValue->nextValue = patternValueList;
							patternValueList = newValue;
						}
					}
				}
				q = q->nextValue;
			}
			if(patternValueList != NULL)
				return maxValue(patternValueList);	// contextual prediction
			currentPattern--;
		}
		if(contextual == 2 && p->stride[0] == p->stride[1])	// stride prediction of hybrid predictor
			return p->values->value + p->stride[0];
		else return p->values->value;	// the last value
	}
	return 0;
}

void freeValueList(LVPTvalueList *values)
{
	LVPTvalueList p = *values;
	LVPTvalueList q;
	while(p != NULL)
	{
		q = p->nextValue;
		free(p);
		p = q;
	}

}

int foundAssociativeLVPTAddress(md_addr_t addr, sword_t value, int history, LVPTaddrList *lvpt, int LVPTdim, int contextual, int pattern, int k, int reg, int trainingType, int train, int iterations, float threshold, int automat, int biti1, int neural)
{
  
  LVPTaddrList p = *lvpt;
  LVPTaddrList q; 
  int i,t, ct_iterations;
  int found = 0;
  float max_val;
  int max_index;
  int max_automat;
  if(*lvpt == NULL)
	  return found;
  if(p->addr == addr)
  {
		found = 1;
		if(p->values != NULL)
		{
			sword_t predictedValue;
			if(!contextual) predictedValue = predictStride(p, history, contextual, pattern);
			if(contextual == 1) predictedValue = predictContextual(p, history, contextual, pattern);
			if(contextual == 1 && history == 1) predictedValue = predictLastValue(p, history, contextual, pattern);	
			if(contextual == 2) predictedValue = predictHisteresisHibrid(p, history, contextual,pattern);			
			if(contextual == 3)	//neural hybrid
			{
				for(t = 0; t<k; t++)
					in[t] = last_value[t];
				for(t = k; t<2*k; t++)
					in[t] = stride[t];
				for(t = 2*k; t<3*k; t++)
					in[t] = context[t];
				if(predictLastValue(p, history, contextual, pattern) == value)
				{
					lvalue = 1;
					if(state_lv[reg] < 3) state_lv[reg] ++;
				}
				else
				{
					lvalue = 0;
					if(state_lv[reg] > 0) state_lv[reg] --;
				}
				if(ct_last_value < k)
				{
					last_value[ct_last_value] = lvalue;
					ct_last_value ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						last_value[t] = last_value[t-1];
					last_value[0] = lvalue;
				}

				if(predictStride(p, history, contextual, pattern) == value)
				{
					svalue = 1;
					if(state_stride[reg] < 3) state_stride[reg] ++;
				}
				else
				{
					svalue = 0;
					if(state_stride[reg] > 0) state_stride[reg] --;
				}
				if(ct_stride < k)
				{
					stride[ct_stride] = svalue;
					ct_stride ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						stride[t] = stride[t-1];
					stride[0] = svalue;
				}
				
				if(predictContextual(p, history, contextual, pattern) == value)
				{
					cvalue = 1;
					if(state_context[reg] < 3) state_context[reg] ++;
				}
				else
				{
					cvalue = 0;
					if(state_context[reg] > 0) state_context[reg] --;
				}
				if(ct_context < k)
				{
					context[ct_context] = cvalue;
					ct_context ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						context[t] = context[t-1];
					context[0] = cvalue;
				}	
				
				switch(neural)
				{
					case 0:	// clasic cu automat
					{
						max_automat = state_lv[reg];
						if( state_stride[reg] > max_automat )
							max_automat = state_stride[reg];
						if( state_context[reg] > max_automat )
							max_automat = state_context[reg];
						m1 = -1; m2 = -1; m3 = -1;
						if(state_lv[reg] == max_automat )	
							m1 = maxim(last_value, k);
						if(state_stride[reg] == max_automat)
							m2 = maxim(stride, k);
						if(state_context[reg] == max_automat)
							m3 = maxim(context, k);
						max_val = m1;
						max_index = 0; 
						if(m2 > max_val)
						{
							max_val = m2;	
							max_index = 1;
						}	
						if(m3 > max_val)
						{
							max_val = m3;	
							max_index = 2;
						}
						switch( max_index )
						{
							case 0:
							{
								if(state_lv[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_lv[reg] >= automat)&&((max_index == 0)&&(lvalue == 1))) 						 														neuralValuePrediction ++;
								break;
							}
							case 1:
							{	
								if(state_stride[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_stride[reg] >= automat)&&((max_index == 1)&&(svalue == 1))) 						 												neuralValuePrediction ++;
								break;
							}
							case 2:
							{
								if(state_context[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_context[reg] >= automat)&&((max_index == 2)&&(cvalue == 1))) 						 												neuralValuePrediction ++;
								break;
							}
						}
						break;
					}
					case 1:	// clasic cu nr de biti 1
					{
					
						max_index = 0; 
						max_val = 0;
						m1 = maxim(last_value, k);
						m2 = maxim(stride, k);
						m3 = maxim(context, k);
						if(m1 > max_val)
						{
							max_val = m1;	
							max_index = 0;
						}
						if(m2 > max_val)
						{
							max_val = m2;	
							max_index = 1;
						}
						if(m3 > max_val)
						{
							max_val = m3;	
							max_index = 2;
						}
				
						switch( max_index )
						{
							case 0:
							{
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)&&((max_index == 0)&&(lvalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
							case 1:
							{	
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)  &&((max_index == 1)&&(svalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
							case 2:
							{
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)&&((max_index == 2)&&(cvalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
						}
						break;
					}
					
					case 2:	//neural network cu threshold
					{
						forward(in, out);
						max_index = 0;
						max_val = out[0];
						for(t = 1; t<3; t++)
							if(out[t]>max_val) 
							{
								max_val = out[t];
								max_index = t;
							}

						if(max_val > threshold) 
							NeuralTotalPrediction ++;
						if( (max_val > threshold)&&(((max_index == 0)&&(lvalue == 1))||((max_index == 1)&&(svalue == 1))||((max_index == 2)&&(cvalue == 1))) )  				 									neuralValuePrediction ++;
						
						if(lvalue == 1) tp[0] = 1;
							else	tp[0] = 0;
						if(svalue == 1) tp[1] = 1;
							else	tp[1] = 0;
						if(cvalue == 1) tp[2] = 1;
							else	tp[2] = 0;
						backward(tp, in, out); 

						if( (trainingType == 1)&&(train == 1) )	
						{
							ct_iterations = 0;
						 while( (max_val < threshold)&&(ct_iterations<iterations) )
							{
								forward(in, out);
								max_val = out[0];
								for(t = 1; t<3; t++)
									if(out[t]>max_val) 
									{
										max_val = out[t];
										max_index = t;
									}
								backward(tp, in, out); 
								ct_iterations ++;
							}
						} 
						break;
					}
				}
			}	

			if(value == predictedValue)
			{
				if(p->automat == 2 || p->automat == 3) /* predictable */
				{
					valuePrediction++;
					classifiedPred++;
					predictable++;
				}
				if(p->automat == 0 || p->automat == 1) /* unpredictable */
					classifiedUnpred++;
				if(p->automat < 3) 
					p->automat++;
			}
			else
			{
				if(p->automat == 2 || p->automat == 3) /* predictable */
					classifiedPred++;
				if(p->automat == 0 || p->automat == 1) /* unpredictable */
				{
					classifiedUnpred++;
					unpredictable++;
				}
				if(p->automat > 0)
					p->automat--;
			}
		}
		else
		{
			if(p->automat > 0)
				p->automat--;
		}
		insertLVPTValue(p, value, history, contextual);
		return found;
  }  
  else
  {
	q = p->nextAddress;
    for(i=1;; i++)
	{
		if( (q == NULL) || (i == LVPTdim) ) break;
		if(q->addr == addr)
		{
			found = 1;
			if(q->values != NULL)
			{
			 	sword_t predictedValue;
				if(!contextual) predictedValue = predictStride(p, history, contextual, pattern);
			 	if(contextual == 1) predictedValue = predictContextual(p, history, contextual, pattern);
				if(contextual == 1 && history == 1) predictedValue = predictLastValue(p, history, contextual, pattern);
				if(contextual == 2) predictedValue = predictHisteresisHibrid(p, history, contextual,pattern);		
				if(contextual == 3)	//neural hybrid
			{
				for(t = 0; t<k; t++)
					in[t] = last_value[t];
				for(t = k; t<2*k; t++)
					in[t] = stride[t];
				for(t = 2*k; t<3*k; t++)
					in[t] = context[t];
				if(predictLastValue(p, history, contextual, pattern) == value)
				{
					lvalue = 1;
					if(state_lv[reg] < 3) state_lv[reg] ++;
				}
				else
				{
					lvalue = 0;
					if(state_lv[reg] > 0) state_lv[reg] --;
				}
				if(ct_last_value < k)
				{
					last_value[ct_last_value] = lvalue;
					ct_last_value ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						last_value[t] = last_value[t-1];
					last_value[0] = lvalue;
				}

				if(predictStride(p, history, contextual, pattern) == value)
				{
					svalue = 1;
					if(state_stride[reg] < 3) state_stride[reg] ++;
				}
				else
				{
					svalue = 0;
					if(state_stride[reg] > 0) state_stride[reg] --;
				}
				if(ct_stride < k)
				{
					stride[ct_stride] = svalue;
					ct_stride ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						stride[t] = stride[t-1];
					stride[0] = svalue;
				}
				
				if(predictContextual(p, history, contextual, pattern) == value)
				{
					cvalue = 1;
					if(state_context[reg] < 3) state_context[reg] ++;
				}
				else
				{
					cvalue = 0;
					if(state_context[reg] > 0) state_context[reg] --;
				}
				if(ct_context < k)
				{
					context[ct_context] = cvalue;
					ct_context ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						context[t] = context[t-1];
					context[0] = cvalue;
				}	
				
				switch(neural)
				{
					case 0:	// clasic cu automat
					{
						max_automat = state_lv[reg];
						if( state_stride[reg] > max_automat )
							max_automat = state_stride[reg];
						if( state_context[reg] > max_automat )
							max_automat = state_context[reg];
						m1 = -1; m2 = -1; m3 = -1;
						if(state_lv[reg] == max_automat )	
							m1 = maxim(last_value, k);
						if(state_stride[reg] == max_automat)
							m2 = maxim(stride, k);
						if(state_context[reg] == max_automat)
							m3 = maxim(context, k);
						max_val = m1;
						max_index = 0; 
						if(m2 > max_val)
						{
							max_val = m2;	
							max_index = 1;
						}	
						if(m3 > max_val)
						{
							max_val = m3;	
							max_index = 2;
						}
						switch( max_index )
						{
							case 0:
							{
								if(state_lv[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_lv[reg] >= automat)&&((max_index == 0)&&(lvalue == 1))) 						 														neuralValuePrediction ++;
								break;
							}
							case 1:
							{	
								if(state_stride[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_stride[reg] >= automat)&&((max_index == 1)&&(svalue == 1))) 						 												neuralValuePrediction ++;
								break;
							}
							case 2:
							{
								if(state_context[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_context[reg] >= automat)&&((max_index == 2)&&(cvalue == 1))) 						 												neuralValuePrediction ++;
								break;
							}
						}
						break;
					}
					case 1:	// clasic cu nr de biti 1
					{
					
						max_index = 0; 
						max_val = 0;
						m1 = maxim(last_value, k);
						m2 = maxim(stride, k);
						m3 = maxim(context, k);
						if(m1 > max_val)
						{
							max_val = m1;	
							max_index = 0;
						}
						if(m2 > max_val)
						{
							max_val = m2;	
							max_index = 1;
						}
						if(m3 > max_val)
						{
							max_val = m3;	
							max_index = 2;
						}
				
						switch( max_index )
						{
							case 0:
							{
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)&&((max_index == 0)&&(lvalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
							case 1:
							{	
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)  &&((max_index == 1)&&(svalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
							case 2:
							{
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)&&((max_index == 2)&&(cvalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
						}
						break;
					}
					
					case 2:	//neural network cu threshold
					{
						forward(in, out);
						max_index = 0;
						max_val = out[0];
						for(t = 1; t<3; t++)
							if(out[t]>max_val) 
							{
								max_val = out[t];
								max_index = t;
							}

						if(max_val > threshold) 
							NeuralTotalPrediction ++;
						if( (max_val > threshold)&&(((max_index == 0)&&(lvalue == 1))||((max_index == 1)&&(svalue == 1))||((max_index == 2)&&(cvalue == 1))) )  				 									neuralValuePrediction ++;
						
						if(lvalue == 1) tp[0] = 1;
							else	tp[0] = 0;
						if(svalue == 1) tp[1] = 1;
							else	tp[1] = 0;
						if(cvalue == 1) tp[2] = 1;
							else	tp[2] = 0;
						backward(tp, in, out); 

						if( (trainingType == 1)&&(train == 1) )	
						{
							ct_iterations = 0;
						  while( (max_val < threshold)&&(ct_iterations<iterations) )
							{
								forward(in, out);
								max_val = out[0];
								for(t = 1; t<3; t++)
									if(out[t]>max_val) 
									{
										max_val = out[t];
										max_index = t;
									}
								backward(tp, in, out); 
								ct_iterations ++;
							}
						}
						break;
					}
				}
			}		

				if(value == predictedValue)
				{
					if(q->automat == 2 || q->automat == 3) /* predictable */
					{
						valuePrediction++;
						classifiedPred++;
						predictable++; 
					}
					if(q->automat == 0 || q->automat == 1) /* unpredictable */
						classifiedUnpred++;
					if(q->automat < 3) 
						q->automat++;
				}
				else
				{
					if(q->automat == 2 || q->automat == 3) /* predictable */
						classifiedPred++;
					if(q->automat == 0 || q->automat == 1) /* unpredictable */
					{
						classifiedUnpred++;
						unpredictable++;
					}
					if(q->automat > 0)
						q->automat--;
				}
			}
			else
			{
				if(q->automat > 0)
					q->automat--;				
			}
			insertLVPTValue(q, value, history, contextual);
			/* the address is moved to the first position in the list */
			p->nextAddress = q->nextAddress;
			q->nextAddress = *lvpt;
			*lvpt = q;
			break;
		}
		if(i == LVPTdim-1)
		{
			p->nextAddress = NULL;
			free(q);
			break;
		}
	    p=p->nextAddress;
		q = q->nextAddress;
		}
	 }
	 return found;
}

/* LVPT initialization */
LVPTaddrList LVPTinit(LVPTaddrList l, int LVPTdim)
{
	int i;
	for(i=0; i<LVPTdim; i++)
		l = pushLVPTAddress(l, 0);
	return l;
}

void insertIntoDirrectMappedLVPT(md_addr_t addr, sword_t value, int history, LVPTaddrList *lvpt, int contextual, int LVPTdim, int pattern, int k, int reg, int trainingType, int train, int iterations, float threshold, int automat, int biti1, int neural)
{

	LVPTaddrList p = *lvpt;
	LVPTvalueList q;
	int index;
	int i,t, ct_iterations;
	int max_index;
	float max_val;
                int max_automat;
	index = addr % LVPTdim;
	for(i=0; i<index; i++)
		p = p->nextAddress;
	if(p != NULL)
	{
		if(p->addr != addr)
		{
			p->addr = addr;
			q = p->values;
			p->values = NULL;
			freeValueList(&q);
			p->automat = 0;
		}
		if(p->values != NULL)
		{
			sword_t predictedValue;
			if(!contextual) predictedValue = predictStride(p, history, contextual, pattern);
			if(contextual == 1) predictedValue = predictContextual(p, history, contextual, pattern);
			if(contextual == 1 && history == 1) predictedValue = predictLastValue(p, history, contextual, pattern);	
			if(contextual == 2) predictedValue = predictHisteresisHibrid(p, history, contextual,pattern);	
			if(contextual == 3)	//neural hybrid
			{
				for(t = 0; t<k; t++)
					in[t] = last_value[t];
				for(t = k; t<2*k; t++)
					in[t] = stride[t];
				for(t = 2*k; t<3*k; t++)
					in[t] = context[t];
				if(predictLastValue(p, history, contextual, pattern) == value)
				{
					lvalue = 1;
					if(state_lv[reg] < 3) state_lv[reg] ++;
				}
				else
				{
					lvalue = 0;
					if(state_lv[reg] > 0) state_lv[reg] --;
				}
				if(ct_last_value < k)
				{
					last_value[ct_last_value] = lvalue;
					ct_last_value ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						last_value[t] = last_value[t-1];
					last_value[0] = lvalue;
				}

				if(predictStride(p, history, contextual, pattern) == value)
				{
					svalue = 1;
					if(state_stride[reg] < 3) state_stride[reg] ++;
				}
				else
				{
					svalue = 0;
					if(state_stride[reg] > 0) state_stride[reg] --;
				}
				if(ct_stride < k)
				{
					stride[ct_stride] = svalue;
					ct_stride ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						stride[t] = stride[t-1];
					stride[0] = svalue;
				}
				
				if(predictContextual(p, history, contextual, pattern) == value)
				{
					cvalue = 1;
					if(state_context[reg] < 3) state_context[reg] ++;
				}
				else
				{
					cvalue = 0;
					if(state_context[reg] > 0) state_context[reg] --;
				}
				if(ct_context < k)
				{
					context[ct_context] = cvalue;
					ct_context ++;
				}
				else
				{
					for(t=k-1; t>0; t--)
						context[t] = context[t-1];
					context[0] = cvalue;
				}	
				
				switch(neural)
				{
					case 0:	// clasic cu automat
					{
						max_automat = state_lv[reg];
						if( state_stride[reg] > max_automat )
							max_automat = state_stride[reg];
						if( state_context[reg] > max_automat )
							max_automat = state_context[reg];
						m1 = -1; m2 = -1; m3 = -1;
						if(state_lv[reg] == max_automat )	
							m1 = maxim(last_value, k);
						if(state_stride[reg] == max_automat)
							m2 = maxim(stride, k);
						if(state_context[reg] == max_automat)
							m3 = maxim(context, k);
						max_val = m1;
						max_index = 0; 
						if(m2 > max_val)
						{
							max_val = m2;	
							max_index = 1;
						}	
						if(m3 > max_val)
						{
							max_val = m3;	
							max_index = 2;
						}
						switch( max_index )
						{
							case 0:
							{
								if(state_lv[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_lv[reg] >= automat)&&((max_index == 0)&&(lvalue == 1))) 						 														neuralValuePrediction ++;
								break;
							}
							case 1:
							{	
								if(state_stride[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_stride[reg] >= automat)&&((max_index == 1)&&(svalue == 1))) 						 												neuralValuePrediction ++;
								break;
							}
							case 2:
							{
								if(state_context[reg] >= automat) 
									NeuralTotalPrediction ++;
								if((state_context[reg] >= automat)&&((max_index == 2)&&(cvalue == 1))) 						 												neuralValuePrediction ++;
								break;
							}
						}
						break;
					}
					case 1:	// clasic cu nr de biti 1
					{
					
						max_index = 0; 
						max_val = 0;
						m1 = maxim(last_value, k);
						m2 = maxim(stride, k);
						m3 = maxim(context, k);
						if(m1 > max_val)
						{
							max_val = m1;	
							max_index = 0;
						}
						if(m2 > max_val)
						{
							max_val = m2;	
							max_index = 1;
						}
						if(m3 > max_val)
						{
							max_val = m3;	
							max_index = 2;
						}
				
						switch( max_index )
						{
							case 0:
							{
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)&&((max_index == 0)&&(lvalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
							case 1:
							{	
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)  &&((max_index == 1)&&(svalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
							case 2:
							{
								if(max_val >= biti1) 
									NeuralTotalPrediction ++;
								if((max_val >= biti1)&&((max_index == 2)&&(cvalue == 1))) 						 															neuralValuePrediction ++;
								break;
							}
						}
						break;
					}
					
					case 2:	//neural network cu threshold
					{
						forward(in, out);
						max_index = 0;
						max_val = out[0];
						for(t = 1; t<3; t++)
							if(out[t]>max_val) 
							{
								max_val = out[t];
								max_index = t;
							}

						if(max_val > threshold) 
							NeuralTotalPrediction ++;
						if( (max_val > threshold)&&(((max_index == 0)&&(lvalue == 1))||((max_index == 1)&&(svalue == 1))||((max_index == 2)&&(cvalue == 1))) )  				 									neuralValuePrediction ++;
						
						if(lvalue == 1) tp[0] = 1;
							else	tp[0] = 0;
						if(svalue == 1) tp[1] = 1;
							else	tp[1] = 0;
						if(cvalue == 1) tp[2] = 1;
							else	tp[2] = 0;
						backward(tp, in, out); 

						if( (trainingType == 1)&&(train == 1) )	
						{
							ct_iterations = 0;
						  while( (max_val < threshold)&&(ct_iterations<iterations) )
							{
								forward(in, out);
								max_val = out[0];
								for(t = 1; t<3; t++)
									if(out[t]>max_val) 
									{
										max_val = out[t];
										max_index = t;
									}
								backward(tp, in, out); 
								ct_iterations ++;
							}
						} 
						break;
					}
				}
			}		

			if(value == predictedValue)
			{
				if(p->automat == 2 || p->automat == 3) /* predictable */
				{
					valuePrediction++;
					classifiedPred++;
					predictable++;
				}
				if(p->automat == 0 || p->automat == 1) /* unpredictable */
					classifiedUnpred++;
				if(p->automat < 3) 
					p->automat++;
			}
			else
			{
				if(p->automat == 2 || p->automat == 3) /* predictable */
					classifiedPred++;
				if(p->automat == 0 || p->automat == 1) /* unpredictable */
				{
					classifiedUnpred++;
					unpredictable++;
				}				
				if(p->automat > 0)
					p->automat--;
			}
		}
		else
		{			
			if(p->automat > 0)
				p->automat--;
		}
		insertLVPTValue(p, value, history, contextual);
	}

}

/* register value predictor stats */
void
vpred_reg_stats(struct stat_sdb_t *sdb)	/* stats database */
{

  stat_reg_counter(sdb, "loadValueLocality",
		   "total number of before seen load values",
		   &loadValueLocality, 0, NULL);
  stat_reg_counter(sdb, "valuePrediction",
		   "total number of correctly predicted values",
		   &valuePrediction, 0, NULL);
  stat_reg_counter(sdb, "neuralValuePrediction",
		   "total number of correctly predicted register's values using neural network",
 		   &neuralValuePrediction, 0, NULL);
  stat_reg_counter(sdb, "NeuralTotalPrediction",
		   "total number of predicted register's values using neural network",
		   &NeuralTotalPrediction, 0, NULL);
  stat_reg_counter(sdb, "classifiedPred",
		   "number of loads classified as predictable",
		   &classifiedPred, 0, NULL);
  stat_reg_counter(sdb, "classifiedUnpred",
		   "number of loads classified as unpredictable",
		   &classifiedUnpred, 0, NULL);
  stat_reg_counter(sdb, "predictable",
		   "correctly classified predictable loads",
		   &predictable, 0, NULL);
  stat_reg_counter(sdb, "unpredictable",
		   "correctly classified unpredictable loads",
		   &unpredictable, 0, NULL);
}
