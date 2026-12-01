module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage112 : batchTest batch29 112 batch29Tabs[112] = true := by decide +kernel
theorem batch29Stage113 : batchTest batch29 113 batch29Tabs[113] = true := by decide +kernel
theorem batch29Stage114 : batchTest batch29 114 batch29Tabs[114] = true := by decide +kernel
theorem batch29Stage115 : batchTest batch29 115 batch29Tabs[115] = true := by decide +kernel
theorem batch29Stage116 : batchTest batch29 116 batch29Tabs[116] = true := by decide +kernel
theorem batch29Stage117 : batchTest batch29 117 batch29Tabs[117] = true := by decide +kernel
theorem batch29Stage118 : batchTest batch29 118 batch29Tabs[118] = true := by decide +kernel
theorem batch29Stage119 : batchTest batch29 119 batch29Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
