module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage112 : batchTest batch15 112 batch15Tabs[112] = true := by decide +kernel
theorem batch15Stage113 : batchTest batch15 113 batch15Tabs[113] = true := by decide +kernel
theorem batch15Stage114 : batchTest batch15 114 batch15Tabs[114] = true := by decide +kernel
theorem batch15Stage115 : batchTest batch15 115 batch15Tabs[115] = true := by decide +kernel
theorem batch15Stage116 : batchTest batch15 116 batch15Tabs[116] = true := by decide +kernel
theorem batch15Stage117 : batchTest batch15 117 batch15Tabs[117] = true := by decide +kernel
theorem batch15Stage118 : batchTest batch15 118 batch15Tabs[118] = true := by decide +kernel
theorem batch15Stage119 : batchTest batch15 119 batch15Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
