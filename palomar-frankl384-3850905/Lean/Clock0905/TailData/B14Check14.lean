module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage112 : batchTest batch14 112 batch14Tabs[112] = true := by decide +kernel
theorem batch14Stage113 : batchTest batch14 113 batch14Tabs[113] = true := by decide +kernel
theorem batch14Stage114 : batchTest batch14 114 batch14Tabs[114] = true := by decide +kernel
theorem batch14Stage115 : batchTest batch14 115 batch14Tabs[115] = true := by decide +kernel
theorem batch14Stage116 : batchTest batch14 116 batch14Tabs[116] = true := by decide +kernel
theorem batch14Stage117 : batchTest batch14 117 batch14Tabs[117] = true := by decide +kernel
theorem batch14Stage118 : batchTest batch14 118 batch14Tabs[118] = true := by decide +kernel
theorem batch14Stage119 : batchTest batch14 119 batch14Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
