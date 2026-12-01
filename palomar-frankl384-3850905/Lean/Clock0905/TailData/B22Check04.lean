module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage32 : batchTest batch22 32 batch22Tabs[32] = true := by decide +kernel
theorem batch22Stage33 : batchTest batch22 33 batch22Tabs[33] = true := by decide +kernel
theorem batch22Stage34 : batchTest batch22 34 batch22Tabs[34] = true := by decide +kernel
theorem batch22Stage35 : batchTest batch22 35 batch22Tabs[35] = true := by decide +kernel
theorem batch22Stage36 : batchTest batch22 36 batch22Tabs[36] = true := by decide +kernel
theorem batch22Stage37 : batchTest batch22 37 batch22Tabs[37] = true := by decide +kernel
theorem batch22Stage38 : batchTest batch22 38 batch22Tabs[38] = true := by decide +kernel
theorem batch22Stage39 : batchTest batch22 39 batch22Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
