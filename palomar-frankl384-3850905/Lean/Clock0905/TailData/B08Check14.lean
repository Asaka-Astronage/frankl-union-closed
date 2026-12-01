module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage112 : batchTest batch8 112 batch8Tabs[112] = true := by decide +kernel
theorem batch8Stage113 : batchTest batch8 113 batch8Tabs[113] = true := by decide +kernel
theorem batch8Stage114 : batchTest batch8 114 batch8Tabs[114] = true := by decide +kernel
theorem batch8Stage115 : batchTest batch8 115 batch8Tabs[115] = true := by decide +kernel
theorem batch8Stage116 : batchTest batch8 116 batch8Tabs[116] = true := by decide +kernel
theorem batch8Stage117 : batchTest batch8 117 batch8Tabs[117] = true := by decide +kernel
theorem batch8Stage118 : batchTest batch8 118 batch8Tabs[118] = true := by decide +kernel
theorem batch8Stage119 : batchTest batch8 119 batch8Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
