module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage32 : batchTest batch18 32 batch18Tabs[32] = true := by decide +kernel
theorem batch18Stage33 : batchTest batch18 33 batch18Tabs[33] = true := by decide +kernel
theorem batch18Stage34 : batchTest batch18 34 batch18Tabs[34] = true := by decide +kernel
theorem batch18Stage35 : batchTest batch18 35 batch18Tabs[35] = true := by decide +kernel
theorem batch18Stage36 : batchTest batch18 36 batch18Tabs[36] = true := by decide +kernel
theorem batch18Stage37 : batchTest batch18 37 batch18Tabs[37] = true := by decide +kernel
theorem batch18Stage38 : batchTest batch18 38 batch18Tabs[38] = true := by decide +kernel
theorem batch18Stage39 : batchTest batch18 39 batch18Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
