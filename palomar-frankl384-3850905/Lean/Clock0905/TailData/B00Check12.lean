module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage96 : batchTest batch0 96 batch0Tabs[96] = true := by decide +kernel
theorem batch0Stage97 : batchTest batch0 97 batch0Tabs[97] = true := by decide +kernel
theorem batch0Stage98 : batchTest batch0 98 batch0Tabs[98] = true := by decide +kernel
theorem batch0Stage99 : batchTest batch0 99 batch0Tabs[99] = true := by decide +kernel
theorem batch0Stage100 : batchTest batch0 100 batch0Tabs[100] = true := by decide +kernel
theorem batch0Stage101 : batchTest batch0 101 batch0Tabs[101] = true := by decide +kernel
theorem batch0Stage102 : batchTest batch0 102 batch0Tabs[102] = true := by decide +kernel
theorem batch0Stage103 : batchTest batch0 103 batch0Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
