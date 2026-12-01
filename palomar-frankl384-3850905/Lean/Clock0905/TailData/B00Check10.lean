module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage80 : batchTest batch0 80 batch0Tabs[80] = true := by decide +kernel
theorem batch0Stage81 : batchTest batch0 81 batch0Tabs[81] = true := by decide +kernel
theorem batch0Stage82 : batchTest batch0 82 batch0Tabs[82] = true := by decide +kernel
theorem batch0Stage83 : batchTest batch0 83 batch0Tabs[83] = true := by decide +kernel
theorem batch0Stage84 : batchTest batch0 84 batch0Tabs[84] = true := by decide +kernel
theorem batch0Stage85 : batchTest batch0 85 batch0Tabs[85] = true := by decide +kernel
theorem batch0Stage86 : batchTest batch0 86 batch0Tabs[86] = true := by decide +kernel
theorem batch0Stage87 : batchTest batch0 87 batch0Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
