module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage112 : batchTest batch18 112 batch18Tabs[112] = true := by decide +kernel
theorem batch18Stage113 : batchTest batch18 113 batch18Tabs[113] = true := by decide +kernel
theorem batch18Stage114 : batchTest batch18 114 batch18Tabs[114] = true := by decide +kernel
theorem batch18Stage115 : batchTest batch18 115 batch18Tabs[115] = true := by decide +kernel
theorem batch18Stage116 : batchTest batch18 116 batch18Tabs[116] = true := by decide +kernel
theorem batch18Stage117 : batchTest batch18 117 batch18Tabs[117] = true := by decide +kernel
theorem batch18Stage118 : batchTest batch18 118 batch18Tabs[118] = true := by decide +kernel
theorem batch18Stage119 : batchTest batch18 119 batch18Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
