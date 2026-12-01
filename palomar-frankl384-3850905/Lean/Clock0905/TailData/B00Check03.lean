module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage24 : batchTest batch0 24 batch0Tabs[24] = true := by decide +kernel
theorem batch0Stage25 : batchTest batch0 25 batch0Tabs[25] = true := by decide +kernel
theorem batch0Stage26 : batchTest batch0 26 batch0Tabs[26] = true := by decide +kernel
theorem batch0Stage27 : batchTest batch0 27 batch0Tabs[27] = true := by decide +kernel
theorem batch0Stage28 : batchTest batch0 28 batch0Tabs[28] = true := by decide +kernel
theorem batch0Stage29 : batchTest batch0 29 batch0Tabs[29] = true := by decide +kernel
theorem batch0Stage30 : batchTest batch0 30 batch0Tabs[30] = true := by decide +kernel
theorem batch0Stage31 : batchTest batch0 31 batch0Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
