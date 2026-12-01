module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage112 : batchTest batch6 112 batch6Tabs[112] = true := by decide +kernel
theorem batch6Stage113 : batchTest batch6 113 batch6Tabs[113] = true := by decide +kernel
theorem batch6Stage114 : batchTest batch6 114 batch6Tabs[114] = true := by decide +kernel
theorem batch6Stage115 : batchTest batch6 115 batch6Tabs[115] = true := by decide +kernel
theorem batch6Stage116 : batchTest batch6 116 batch6Tabs[116] = true := by decide +kernel
theorem batch6Stage117 : batchTest batch6 117 batch6Tabs[117] = true := by decide +kernel
theorem batch6Stage118 : batchTest batch6 118 batch6Tabs[118] = true := by decide +kernel
theorem batch6Stage119 : batchTest batch6 119 batch6Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
