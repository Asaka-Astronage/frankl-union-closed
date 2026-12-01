module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage40 : batchTest batch0 40 batch0Tabs[40] = true := by decide +kernel
theorem batch0Stage41 : batchTest batch0 41 batch0Tabs[41] = true := by decide +kernel
theorem batch0Stage42 : batchTest batch0 42 batch0Tabs[42] = true := by decide +kernel
theorem batch0Stage43 : batchTest batch0 43 batch0Tabs[43] = true := by decide +kernel
theorem batch0Stage44 : batchTest batch0 44 batch0Tabs[44] = true := by decide +kernel
theorem batch0Stage45 : batchTest batch0 45 batch0Tabs[45] = true := by decide +kernel
theorem batch0Stage46 : batchTest batch0 46 batch0Tabs[46] = true := by decide +kernel
theorem batch0Stage47 : batchTest batch0 47 batch0Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
