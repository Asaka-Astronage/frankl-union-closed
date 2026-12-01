module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage8 : batchTest batch0 8 batch0Tabs[8] = true := by decide +kernel
theorem batch0Stage9 : batchTest batch0 9 batch0Tabs[9] = true := by decide +kernel
theorem batch0Stage10 : batchTest batch0 10 batch0Tabs[10] = true := by decide +kernel
theorem batch0Stage11 : batchTest batch0 11 batch0Tabs[11] = true := by decide +kernel
theorem batch0Stage12 : batchTest batch0 12 batch0Tabs[12] = true := by decide +kernel
theorem batch0Stage13 : batchTest batch0 13 batch0Tabs[13] = true := by decide +kernel
theorem batch0Stage14 : batchTest batch0 14 batch0Tabs[14] = true := by decide +kernel
theorem batch0Stage15 : batchTest batch0 15 batch0Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
