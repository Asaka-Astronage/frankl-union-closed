module

public import Clock0905.TailData.B00Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch0Stage112 : batchTest batch0 112 batch0Tabs[112] = true := by decide +kernel
theorem batch0Stage113 : batchTest batch0 113 batch0Tabs[113] = true := by decide +kernel
theorem batch0Stage114 : batchTest batch0 114 batch0Tabs[114] = true := by decide +kernel
theorem batch0Stage115 : batchTest batch0 115 batch0Tabs[115] = true := by decide +kernel
theorem batch0Stage116 : batchTest batch0 116 batch0Tabs[116] = true := by decide +kernel
theorem batch0Stage117 : batchTest batch0 117 batch0Tabs[117] = true := by decide +kernel
theorem batch0Stage118 : batchTest batch0 118 batch0Tabs[118] = true := by decide +kernel
theorem batch0Stage119 : batchTest batch0 119 batch0Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
