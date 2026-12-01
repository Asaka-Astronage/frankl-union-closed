module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage112 : batchTest batch22 112 batch22Tabs[112] = true := by decide +kernel
theorem batch22Stage113 : batchTest batch22 113 batch22Tabs[113] = true := by decide +kernel
theorem batch22Stage114 : batchTest batch22 114 batch22Tabs[114] = true := by decide +kernel
theorem batch22Stage115 : batchTest batch22 115 batch22Tabs[115] = true := by decide +kernel
theorem batch22Stage116 : batchTest batch22 116 batch22Tabs[116] = true := by decide +kernel
theorem batch22Stage117 : batchTest batch22 117 batch22Tabs[117] = true := by decide +kernel
theorem batch22Stage118 : batchTest batch22 118 batch22Tabs[118] = true := by decide +kernel
theorem batch22Stage119 : batchTest batch22 119 batch22Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
