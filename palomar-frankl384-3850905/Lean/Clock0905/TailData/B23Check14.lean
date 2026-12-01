module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage112 : batchTest batch23 112 batch23Tabs[112] = true := by decide +kernel
theorem batch23Stage113 : batchTest batch23 113 batch23Tabs[113] = true := by decide +kernel
theorem batch23Stage114 : batchTest batch23 114 batch23Tabs[114] = true := by decide +kernel
theorem batch23Stage115 : batchTest batch23 115 batch23Tabs[115] = true := by decide +kernel
theorem batch23Stage116 : batchTest batch23 116 batch23Tabs[116] = true := by decide +kernel
theorem batch23Stage117 : batchTest batch23 117 batch23Tabs[117] = true := by decide +kernel
theorem batch23Stage118 : batchTest batch23 118 batch23Tabs[118] = true := by decide +kernel
theorem batch23Stage119 : batchTest batch23 119 batch23Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
