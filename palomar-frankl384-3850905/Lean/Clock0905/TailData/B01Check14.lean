module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage112 : batchTest batch1 112 batch1Tabs[112] = true := by decide +kernel
theorem batch1Stage113 : batchTest batch1 113 batch1Tabs[113] = true := by decide +kernel
theorem batch1Stage114 : batchTest batch1 114 batch1Tabs[114] = true := by decide +kernel
theorem batch1Stage115 : batchTest batch1 115 batch1Tabs[115] = true := by decide +kernel
theorem batch1Stage116 : batchTest batch1 116 batch1Tabs[116] = true := by decide +kernel
theorem batch1Stage117 : batchTest batch1 117 batch1Tabs[117] = true := by decide +kernel
theorem batch1Stage118 : batchTest batch1 118 batch1Tabs[118] = true := by decide +kernel
theorem batch1Stage119 : batchTest batch1 119 batch1Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
