module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage0 : batchTest batch0 0 batch0Tabs[0] = true := by decide +kernel
theorem batch0Stage1 : batchTest batch0 1 batch0Tabs[1] = true := by decide +kernel
theorem batch0Stage2 : batchTest batch0 2 batch0Tabs[2] = true := by decide +kernel
theorem batch0Stage3 : batchTest batch0 3 batch0Tabs[3] = true := by decide +kernel
theorem batch0Stage4 : batchTest batch0 4 batch0Tabs[4] = true := by decide +kernel
theorem batch0Stage5 : batchTest batch0 5 batch0Tabs[5] = true := by decide +kernel
theorem batch0Stage6 : batchTest batch0 6 batch0Tabs[6] = true := by decide +kernel
theorem batch0Stage7 : batchTest batch0 7 batch0Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
