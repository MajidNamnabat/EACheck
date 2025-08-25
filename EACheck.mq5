//+------------------------------------------------------------------+
//|                                                      EACheck.mq4 |
//|                                                  Majid Namanabat |
//|                                                maj.nam@gmail.com |
//+------------------------------------------------------------------+
#property copyright "Majid Namnabat"
#property link      "maj.nam@gmail.com"
#property version   "1.00"
#property strict
#define INDICATOR_RELATED_NAME "Vertex Mod Alerts Arrows MT5 by TFLab"
#property tester_indicator INDICATOR_RELATED_NAME
int m_nIndicatorHandle = 0;
//+------------------------------------------------------------------+
//| Expert initialization function                                   |
//+------------------------------------------------------------------+
int OnInit()
  {
//---

//---
   m_nIndicatorHandle = iCustom(NULL,0,INDICATOR_RELATED_NAME);
   if(m_nIndicatorHandle==INVALID_HANDLE)
     {
      //--- tell about the failure and output the error code
      PrintFormat("Failed to create handle of the iCustom indicator for the symbol %s/%s, error code %d",
                  Symbol(),
                  EnumToString((ENUM_TIMEFRAMES)PERIOD_CURRENT),
                  GetLastError());
     }

   return(INIT_SUCCEEDED);
  }
//+------------------------------------------------------------------+
//| Expert deinitialization function                                 |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
  {
//---
   IndicatorRelease(m_nIndicatorHandle);

  }
//+------------------------------------------------------------------+
//| Expert tick function                                             |
//+------------------------------------------------------------------+
void OnTick()
  {
//---
//Print ("On Tick");
   for(int b=0; b<3; b++)
     {
      //double fResult = iCustom(NULL,0,INDICATOR_RELATED_NAME,b,n);
      double fValueArr[];
      ArrayResize(fValueArr,5);
      ArraySetAsSeries(fValueArr,true);
      getBuffer(b,5,fValueArr);
      for(int n=0; n<5; n++)
        {
         if(fValueArr[n]!=EMPTY_VALUE)
           {
            Print("Buf "+IntegerToString(b)+" Time:" + TimeToString(iTime(NULL,Period(),n)) + " Price: " + DoubleToString(iClose(NULL,Period(),n)) + " Buf : "+DoubleToString(fValueArr[n]));
           }
         // fResult = iCustom(NULL,0,"SEFC BullsBears",60,4,n);
         /*if(fResult>0.0f)
            Print("Buf4: Time:" + TimeToStr(iTime(NULL,0,n)) + "Price: " + DoubleToStr(iClose(NULL,0,n)) + "Buf:"+DoubleToStr(fResult));
          fResult = iCustom(NULL,0,"lucky-reversal-indicator-v3",60,7,n);
         if(fResult>0.0f)
            Print("Buf7: Time:" + TimeToStr(iTime(NULL,0,n)) + "Price: " + DoubleToStr(iClose(NULL,0,n)) + "Buf:"+DoubleToStr(fResult));*/
        }
     }
  }
//+------------------------------------------------------------------+
//| Tester function                                                  |
//+------------------------------------------------------------------+
double OnTester()
  {
//---
   double ret=0.0;
//---

//---
   return(ret);
  }
//+------------------------------------------------------------------+
//| ChartEvent function                                              |
//+------------------------------------------------------------------+
void OnChartEvent(const int id,
                  const long &lparam,
                  const double &dparam,
                  const string &sparam)
  {
//---

  }
//+------------------------------------------------------------------+
//+------------------------------------------------------------------+
bool          getBuffer(int nBuffer,int arraySize,double& arrayData[])
  {
   int i=0;
   int nBarsCalc=BarsCalculated(m_nIndicatorHandle);
   for(i=0;i<100;i++)
     {
      nBarsCalc = BarsCalculated(m_nIndicatorHandle);
      if(nBarsCalc>arraySize)
         break;
      Sleep(50);

     }
//PrintFormat("CopyPushDivergence_MQ Wait %d %d",i,nBarsCalc);
   if(nBarsCalc>arraySize)
     {
      int copy=CopyBuffer(m_nIndicatorHandle,nBuffer,0,arraySize,arrayData);
      //Print("copy = ",copy,"    rates_total = ",rates_total);
      //--- If our attempt has failed - Report this
      if(copy<=0)
        {
         PrintFormat("An attempt to get the values if m_nIndicatorHandle has failed %d %d",copy,m_nIndicatorHandle);
         return false;
        }
      else
        {
         //PrintFormat("CopyBuffer return true , %d ",copy);
        }
      return true;
     }
   else
     {
      PrintFormat("m_nIndicatorHandle nBarsCalc<arraySize %d %d",nBarsCalc,arraySize);
      return false;

     }
   return false;
  }
//+------------------------------------------------------------------+
