module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage112 : batchTest batch27 112 batch27Tabs[112] = true := by decide +kernel
theorem batch27Stage113 : batchTest batch27 113 batch27Tabs[113] = true := by decide +kernel
theorem batch27Stage114 : batchTest batch27 114 batch27Tabs[114] = true := by decide +kernel
theorem batch27Stage115 : batchTest batch27 115 batch27Tabs[115] = true := by decide +kernel
theorem batch27Stage116 : batchTest batch27 116 batch27Tabs[116] = true := by decide +kernel
theorem batch27Stage117 : batchTest batch27 117 batch27Tabs[117] = true := by decide +kernel
theorem batch27Stage118 : batchTest batch27 118 batch27Tabs[118] = true := by decide +kernel
theorem batch27Stage119 : batchTest batch27 119 batch27Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
