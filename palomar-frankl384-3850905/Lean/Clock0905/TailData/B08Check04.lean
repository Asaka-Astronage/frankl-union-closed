module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage32 : batchTest batch8 32 batch8Tabs[32] = true := by decide +kernel
theorem batch8Stage33 : batchTest batch8 33 batch8Tabs[33] = true := by decide +kernel
theorem batch8Stage34 : batchTest batch8 34 batch8Tabs[34] = true := by decide +kernel
theorem batch8Stage35 : batchTest batch8 35 batch8Tabs[35] = true := by decide +kernel
theorem batch8Stage36 : batchTest batch8 36 batch8Tabs[36] = true := by decide +kernel
theorem batch8Stage37 : batchTest batch8 37 batch8Tabs[37] = true := by decide +kernel
theorem batch8Stage38 : batchTest batch8 38 batch8Tabs[38] = true := by decide +kernel
theorem batch8Stage39 : batchTest batch8 39 batch8Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
