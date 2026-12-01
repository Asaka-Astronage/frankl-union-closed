module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage112 : batchTest batch17 112 batch17Tabs[112] = true := by decide +kernel
theorem batch17Stage113 : batchTest batch17 113 batch17Tabs[113] = true := by decide +kernel
theorem batch17Stage114 : batchTest batch17 114 batch17Tabs[114] = true := by decide +kernel
theorem batch17Stage115 : batchTest batch17 115 batch17Tabs[115] = true := by decide +kernel
theorem batch17Stage116 : batchTest batch17 116 batch17Tabs[116] = true := by decide +kernel
theorem batch17Stage117 : batchTest batch17 117 batch17Tabs[117] = true := by decide +kernel
theorem batch17Stage118 : batchTest batch17 118 batch17Tabs[118] = true := by decide +kernel
theorem batch17Stage119 : batchTest batch17 119 batch17Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
