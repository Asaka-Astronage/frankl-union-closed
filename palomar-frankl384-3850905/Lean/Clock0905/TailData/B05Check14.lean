module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage112 : batchTest batch5 112 batch5Tabs[112] = true := by decide +kernel
theorem batch5Stage113 : batchTest batch5 113 batch5Tabs[113] = true := by decide +kernel
theorem batch5Stage114 : batchTest batch5 114 batch5Tabs[114] = true := by decide +kernel
theorem batch5Stage115 : batchTest batch5 115 batch5Tabs[115] = true := by decide +kernel
theorem batch5Stage116 : batchTest batch5 116 batch5Tabs[116] = true := by decide +kernel
theorem batch5Stage117 : batchTest batch5 117 batch5Tabs[117] = true := by decide +kernel
theorem batch5Stage118 : batchTest batch5 118 batch5Tabs[118] = true := by decide +kernel
theorem batch5Stage119 : batchTest batch5 119 batch5Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
