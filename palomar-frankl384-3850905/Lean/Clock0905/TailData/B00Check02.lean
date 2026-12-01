module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage16 : batchTest batch0 16 batch0Tabs[16] = true := by decide +kernel
theorem batch0Stage17 : batchTest batch0 17 batch0Tabs[17] = true := by decide +kernel
theorem batch0Stage18 : batchTest batch0 18 batch0Tabs[18] = true := by decide +kernel
theorem batch0Stage19 : batchTest batch0 19 batch0Tabs[19] = true := by decide +kernel
theorem batch0Stage20 : batchTest batch0 20 batch0Tabs[20] = true := by decide +kernel
theorem batch0Stage21 : batchTest batch0 21 batch0Tabs[21] = true := by decide +kernel
theorem batch0Stage22 : batchTest batch0 22 batch0Tabs[22] = true := by decide +kernel
theorem batch0Stage23 : batchTest batch0 23 batch0Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
