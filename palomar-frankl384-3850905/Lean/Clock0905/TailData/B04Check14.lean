module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage112 : batchTest batch4 112 batch4Tabs[112] = true := by decide +kernel
theorem batch4Stage113 : batchTest batch4 113 batch4Tabs[113] = true := by decide +kernel
theorem batch4Stage114 : batchTest batch4 114 batch4Tabs[114] = true := by decide +kernel
theorem batch4Stage115 : batchTest batch4 115 batch4Tabs[115] = true := by decide +kernel
theorem batch4Stage116 : batchTest batch4 116 batch4Tabs[116] = true := by decide +kernel
theorem batch4Stage117 : batchTest batch4 117 batch4Tabs[117] = true := by decide +kernel
theorem batch4Stage118 : batchTest batch4 118 batch4Tabs[118] = true := by decide +kernel
theorem batch4Stage119 : batchTest batch4 119 batch4Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
