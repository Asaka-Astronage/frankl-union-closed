module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage112 : batchTest batch21 112 batch21Tabs[112] = true := by decide +kernel
theorem batch21Stage113 : batchTest batch21 113 batch21Tabs[113] = true := by decide +kernel
theorem batch21Stage114 : batchTest batch21 114 batch21Tabs[114] = true := by decide +kernel
theorem batch21Stage115 : batchTest batch21 115 batch21Tabs[115] = true := by decide +kernel
theorem batch21Stage116 : batchTest batch21 116 batch21Tabs[116] = true := by decide +kernel
theorem batch21Stage117 : batchTest batch21 117 batch21Tabs[117] = true := by decide +kernel
theorem batch21Stage118 : batchTest batch21 118 batch21Tabs[118] = true := by decide +kernel
theorem batch21Stage119 : batchTest batch21 119 batch21Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
