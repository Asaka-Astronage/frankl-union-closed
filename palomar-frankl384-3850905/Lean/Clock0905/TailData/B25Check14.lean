module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage112 : batchTest batch25 112 batch25Tabs[112] = true := by decide +kernel
theorem batch25Stage113 : batchTest batch25 113 batch25Tabs[113] = true := by decide +kernel
theorem batch25Stage114 : batchTest batch25 114 batch25Tabs[114] = true := by decide +kernel
theorem batch25Stage115 : batchTest batch25 115 batch25Tabs[115] = true := by decide +kernel
theorem batch25Stage116 : batchTest batch25 116 batch25Tabs[116] = true := by decide +kernel
theorem batch25Stage117 : batchTest batch25 117 batch25Tabs[117] = true := by decide +kernel
theorem batch25Stage118 : batchTest batch25 118 batch25Tabs[118] = true := by decide +kernel
theorem batch25Stage119 : batchTest batch25 119 batch25Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
