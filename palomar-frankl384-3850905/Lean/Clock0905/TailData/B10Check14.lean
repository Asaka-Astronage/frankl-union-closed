module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage112 : batchTest batch10 112 batch10Tabs[112] = true := by decide +kernel
theorem batch10Stage113 : batchTest batch10 113 batch10Tabs[113] = true := by decide +kernel
theorem batch10Stage114 : batchTest batch10 114 batch10Tabs[114] = true := by decide +kernel
theorem batch10Stage115 : batchTest batch10 115 batch10Tabs[115] = true := by decide +kernel
theorem batch10Stage116 : batchTest batch10 116 batch10Tabs[116] = true := by decide +kernel
theorem batch10Stage117 : batchTest batch10 117 batch10Tabs[117] = true := by decide +kernel
theorem batch10Stage118 : batchTest batch10 118 batch10Tabs[118] = true := by decide +kernel
theorem batch10Stage119 : batchTest batch10 119 batch10Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
