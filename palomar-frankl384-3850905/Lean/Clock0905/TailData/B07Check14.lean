module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage112 : batchTest batch7 112 batch7Tabs[112] = true := by decide +kernel
theorem batch7Stage113 : batchTest batch7 113 batch7Tabs[113] = true := by decide +kernel
theorem batch7Stage114 : batchTest batch7 114 batch7Tabs[114] = true := by decide +kernel
theorem batch7Stage115 : batchTest batch7 115 batch7Tabs[115] = true := by decide +kernel
theorem batch7Stage116 : batchTest batch7 116 batch7Tabs[116] = true := by decide +kernel
theorem batch7Stage117 : batchTest batch7 117 batch7Tabs[117] = true := by decide +kernel
theorem batch7Stage118 : batchTest batch7 118 batch7Tabs[118] = true := by decide +kernel
theorem batch7Stage119 : batchTest batch7 119 batch7Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
