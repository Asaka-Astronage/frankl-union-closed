module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage112 : batchTest batch16 112 batch16Tabs[112] = true := by decide +kernel
theorem batch16Stage113 : batchTest batch16 113 batch16Tabs[113] = true := by decide +kernel
theorem batch16Stage114 : batchTest batch16 114 batch16Tabs[114] = true := by decide +kernel
theorem batch16Stage115 : batchTest batch16 115 batch16Tabs[115] = true := by decide +kernel
theorem batch16Stage116 : batchTest batch16 116 batch16Tabs[116] = true := by decide +kernel
theorem batch16Stage117 : batchTest batch16 117 batch16Tabs[117] = true := by decide +kernel
theorem batch16Stage118 : batchTest batch16 118 batch16Tabs[118] = true := by decide +kernel
theorem batch16Stage119 : batchTest batch16 119 batch16Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
