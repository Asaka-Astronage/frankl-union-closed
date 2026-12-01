module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage112 : batchTest batch11 112 batch11Tabs[112] = true := by decide +kernel
theorem batch11Stage113 : batchTest batch11 113 batch11Tabs[113] = true := by decide +kernel
theorem batch11Stage114 : batchTest batch11 114 batch11Tabs[114] = true := by decide +kernel
theorem batch11Stage115 : batchTest batch11 115 batch11Tabs[115] = true := by decide +kernel
theorem batch11Stage116 : batchTest batch11 116 batch11Tabs[116] = true := by decide +kernel
theorem batch11Stage117 : batchTest batch11 117 batch11Tabs[117] = true := by decide +kernel
theorem batch11Stage118 : batchTest batch11 118 batch11Tabs[118] = true := by decide +kernel
theorem batch11Stage119 : batchTest batch11 119 batch11Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
