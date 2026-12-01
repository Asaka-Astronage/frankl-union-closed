module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage112 : batchTest batch19 112 batch19Tabs[112] = true := by decide +kernel
theorem batch19Stage113 : batchTest batch19 113 batch19Tabs[113] = true := by decide +kernel
theorem batch19Stage114 : batchTest batch19 114 batch19Tabs[114] = true := by decide +kernel
theorem batch19Stage115 : batchTest batch19 115 batch19Tabs[115] = true := by decide +kernel
theorem batch19Stage116 : batchTest batch19 116 batch19Tabs[116] = true := by decide +kernel
theorem batch19Stage117 : batchTest batch19 117 batch19Tabs[117] = true := by decide +kernel
theorem batch19Stage118 : batchTest batch19 118 batch19Tabs[118] = true := by decide +kernel
theorem batch19Stage119 : batchTest batch19 119 batch19Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
