module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage112 : batchTest batch2 112 batch2Tabs[112] = true := by decide +kernel
theorem batch2Stage113 : batchTest batch2 113 batch2Tabs[113] = true := by decide +kernel
theorem batch2Stage114 : batchTest batch2 114 batch2Tabs[114] = true := by decide +kernel
theorem batch2Stage115 : batchTest batch2 115 batch2Tabs[115] = true := by decide +kernel
theorem batch2Stage116 : batchTest batch2 116 batch2Tabs[116] = true := by decide +kernel
theorem batch2Stage117 : batchTest batch2 117 batch2Tabs[117] = true := by decide +kernel
theorem batch2Stage118 : batchTest batch2 118 batch2Tabs[118] = true := by decide +kernel
theorem batch2Stage119 : batchTest batch2 119 batch2Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
