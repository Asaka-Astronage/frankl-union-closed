module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage112 : batchTest batch30 112 batch30Tabs[112] = true := by decide +kernel
theorem batch30Stage113 : batchTest batch30 113 batch30Tabs[113] = true := by decide +kernel
theorem batch30Stage114 : batchTest batch30 114 batch30Tabs[114] = true := by decide +kernel
theorem batch30Stage115 : batchTest batch30 115 batch30Tabs[115] = true := by decide +kernel
theorem batch30Stage116 : batchTest batch30 116 batch30Tabs[116] = true := by decide +kernel
theorem batch30Stage117 : batchTest batch30 117 batch30Tabs[117] = true := by decide +kernel
theorem batch30Stage118 : batchTest batch30 118 batch30Tabs[118] = true := by decide +kernel
theorem batch30Stage119 : batchTest batch30 119 batch30Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
