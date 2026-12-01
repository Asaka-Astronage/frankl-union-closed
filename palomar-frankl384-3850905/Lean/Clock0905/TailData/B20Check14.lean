module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage112 : batchTest batch20 112 batch20Tabs[112] = true := by decide +kernel
theorem batch20Stage113 : batchTest batch20 113 batch20Tabs[113] = true := by decide +kernel
theorem batch20Stage114 : batchTest batch20 114 batch20Tabs[114] = true := by decide +kernel
theorem batch20Stage115 : batchTest batch20 115 batch20Tabs[115] = true := by decide +kernel
theorem batch20Stage116 : batchTest batch20 116 batch20Tabs[116] = true := by decide +kernel
theorem batch20Stage117 : batchTest batch20 117 batch20Tabs[117] = true := by decide +kernel
theorem batch20Stage118 : batchTest batch20 118 batch20Tabs[118] = true := by decide +kernel
theorem batch20Stage119 : batchTest batch20 119 batch20Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
