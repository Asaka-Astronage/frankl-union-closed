module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage112 : batchTest batch28 112 batch28Tabs[112] = true := by decide +kernel
theorem batch28Stage113 : batchTest batch28 113 batch28Tabs[113] = true := by decide +kernel
theorem batch28Stage114 : batchTest batch28 114 batch28Tabs[114] = true := by decide +kernel
theorem batch28Stage115 : batchTest batch28 115 batch28Tabs[115] = true := by decide +kernel
theorem batch28Stage116 : batchTest batch28 116 batch28Tabs[116] = true := by decide +kernel
theorem batch28Stage117 : batchTest batch28 117 batch28Tabs[117] = true := by decide +kernel
theorem batch28Stage118 : batchTest batch28 118 batch28Tabs[118] = true := by decide +kernel
theorem batch28Stage119 : batchTest batch28 119 batch28Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
