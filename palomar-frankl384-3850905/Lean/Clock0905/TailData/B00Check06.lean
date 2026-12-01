module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage48 : batchTest batch0 48 batch0Tabs[48] = true := by decide +kernel
theorem batch0Stage49 : batchTest batch0 49 batch0Tabs[49] = true := by decide +kernel
theorem batch0Stage50 : batchTest batch0 50 batch0Tabs[50] = true := by decide +kernel
theorem batch0Stage51 : batchTest batch0 51 batch0Tabs[51] = true := by decide +kernel
theorem batch0Stage52 : batchTest batch0 52 batch0Tabs[52] = true := by decide +kernel
theorem batch0Stage53 : batchTest batch0 53 batch0Tabs[53] = true := by decide +kernel
theorem batch0Stage54 : batchTest batch0 54 batch0Tabs[54] = true := by decide +kernel
theorem batch0Stage55 : batchTest batch0 55 batch0Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
