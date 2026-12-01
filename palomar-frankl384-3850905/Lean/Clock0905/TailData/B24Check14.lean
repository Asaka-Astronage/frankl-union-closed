module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage112 : batchTest batch24 112 batch24Tabs[112] = true := by decide +kernel
theorem batch24Stage113 : batchTest batch24 113 batch24Tabs[113] = true := by decide +kernel
theorem batch24Stage114 : batchTest batch24 114 batch24Tabs[114] = true := by decide +kernel
theorem batch24Stage115 : batchTest batch24 115 batch24Tabs[115] = true := by decide +kernel
theorem batch24Stage116 : batchTest batch24 116 batch24Tabs[116] = true := by decide +kernel
theorem batch24Stage117 : batchTest batch24 117 batch24Tabs[117] = true := by decide +kernel
theorem batch24Stage118 : batchTest batch24 118 batch24Tabs[118] = true := by decide +kernel
theorem batch24Stage119 : batchTest batch24 119 batch24Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
