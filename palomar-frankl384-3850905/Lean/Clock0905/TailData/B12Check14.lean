module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage112 : batchTest batch12 112 batch12Tabs[112] = true := by decide +kernel
theorem batch12Stage113 : batchTest batch12 113 batch12Tabs[113] = true := by decide +kernel
theorem batch12Stage114 : batchTest batch12 114 batch12Tabs[114] = true := by decide +kernel
theorem batch12Stage115 : batchTest batch12 115 batch12Tabs[115] = true := by decide +kernel
theorem batch12Stage116 : batchTest batch12 116 batch12Tabs[116] = true := by decide +kernel
theorem batch12Stage117 : batchTest batch12 117 batch12Tabs[117] = true := by decide +kernel
theorem batch12Stage118 : batchTest batch12 118 batch12Tabs[118] = true := by decide +kernel
theorem batch12Stage119 : batchTest batch12 119 batch12Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
