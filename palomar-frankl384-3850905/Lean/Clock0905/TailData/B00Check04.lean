module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage32 : batchTest batch0 32 batch0Tabs[32] = true := by decide +kernel
theorem batch0Stage33 : batchTest batch0 33 batch0Tabs[33] = true := by decide +kernel
theorem batch0Stage34 : batchTest batch0 34 batch0Tabs[34] = true := by decide +kernel
theorem batch0Stage35 : batchTest batch0 35 batch0Tabs[35] = true := by decide +kernel
theorem batch0Stage36 : batchTest batch0 36 batch0Tabs[36] = true := by decide +kernel
theorem batch0Stage37 : batchTest batch0 37 batch0Tabs[37] = true := by decide +kernel
theorem batch0Stage38 : batchTest batch0 38 batch0Tabs[38] = true := by decide +kernel
theorem batch0Stage39 : batchTest batch0 39 batch0Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
