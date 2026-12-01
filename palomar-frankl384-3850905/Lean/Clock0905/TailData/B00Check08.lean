module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage64 : batchTest batch0 64 batch0Tabs[64] = true := by decide +kernel
theorem batch0Stage65 : batchTest batch0 65 batch0Tabs[65] = true := by decide +kernel
theorem batch0Stage66 : batchTest batch0 66 batch0Tabs[66] = true := by decide +kernel
theorem batch0Stage67 : batchTest batch0 67 batch0Tabs[67] = true := by decide +kernel
theorem batch0Stage68 : batchTest batch0 68 batch0Tabs[68] = true := by decide +kernel
theorem batch0Stage69 : batchTest batch0 69 batch0Tabs[69] = true := by decide +kernel
theorem batch0Stage70 : batchTest batch0 70 batch0Tabs[70] = true := by decide +kernel
theorem batch0Stage71 : batchTest batch0 71 batch0Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
