//+------------------------------------------------------------------+
//|                               BlackBox_Repaint_Latency_Audit.mq5 |
//|                                          Copyright 2026, XQuant  |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2026, XQuant"
#property link      "https://www.mql5.com/en/blogs/post/783868"
#property version   "1.00"
#property script_show_inputs

input string InpIndicatorPath = "Market\\XQuant TA Hub"; // Indicator path in MQL5\Indicators
input int    InpBufferIndex   = 0;                        // Buffer index to audit
input int    InpClosedBars    = 100;                      // Closed bars to check for NaN/Inf & stability

//+------------------------------------------------------------------+
//| Script program start function                                    |
//+------------------------------------------------------------------+
void OnStart()
  {
   ulong t0 = GetMicrosecondCount();
   int handle = iCustom(_Symbol, _Period, InpIndicatorPath);
   if(handle == INVALID_HANDLE)
     {
      PrintFormat("[AUDIT ERROR] Failed to load indicator: %s (Error=%d)", InpIndicatorPath, GetLastError());
      return;
     }

   // Wait briefly for indicator buffer calculation
   int retries = 0;
   while(BarsCalculated(handle) <= InpClosedBars && retries < 50)
     {
      Sleep(20);
      retries++;
     }

   double buf1[], buf2[];
   ArraySetAsSeries(buf1, true);
   ArraySetAsSeries(buf2, true);

   ulong t_copy_start = GetMicrosecondCount();
   int copied1 = CopyBuffer(handle, InpBufferIndex, 1, InpClosedBars, buf1);
   ulong t_copy_end = GetMicrosecondCount();

   Sleep(500); // Wait for incoming ticks to test closed-bar immutability
   int copied2 = CopyBuffer(handle, InpBufferIndex, 1, InpClosedBars, buf2);

   if(copied1 < InpClosedBars || copied2 < InpClosedBars)
     {
      PrintFormat("[AUDIT WARN] Insufficient bars copied (%d / %d)", copied1, InpClosedBars);
      IndicatorRelease(handle);
      return;
     }

   int nan_count = 0;
   double max_closed_drift = 0.0;

   for(int i = 0; i < InpClosedBars; i++)
     {
      if(!MathIsValidNumber(buf1[i]) && buf1[i] != EMPTY_VALUE)
         nan_count++;

      if(buf1[i] != EMPTY_VALUE && buf2[i] != EMPTY_VALUE)
        {
         double diff = MathAbs(buf1[i] - buf2[i]);
         if(diff > max_closed_drift)
            max_closed_drift = diff;
        }
     }

   ulong total_us = GetMicrosecondCount() - t0;
   ulong read_us  = t_copy_end - t_copy_start;

   Print("====================================================================");
   PrintFormat("XQuant Black-Box Indicator Audit | %s | %s %s", InpIndicatorPath, _Symbol, EnumToString(_Period));
   PrintFormat("Closed Bars Audited (1..%d) | MaxClosedDrift = %.8f | NaN/Inf Count = %d", InpClosedBars, max_closed_drift, nan_count);
   PrintFormat("Buffer Read Latency = %I64u us | Total Init+Audit Time = %I64u us", read_us, total_us);
   Print("====================================================================");

   IndicatorRelease(handle);
  }
//+------------------------------------------------------------------+
