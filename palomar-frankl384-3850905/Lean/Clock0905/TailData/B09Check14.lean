module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage112 : batchTest batch9 112 batch9Tabs[112] = true := by decide +kernel
theorem batch9Stage113 : batchTest batch9 113 batch9Tabs[113] = true := by decide +kernel
theorem batch9Stage114 : batchTest batch9 114 batch9Tabs[114] = true := by decide +kernel
theorem batch9Stage115 : batchTest batch9 115 batch9Tabs[115] = true := by decide +kernel
theorem batch9Stage116 : batchTest batch9 116 batch9Tabs[116] = true := by decide +kernel
theorem batch9Stage117 : batchTest batch9 117 batch9Tabs[117] = true := by decide +kernel
theorem batch9Stage118 : batchTest batch9 118 batch9Tabs[118] = true := by decide +kernel
theorem batch9Stage119 : batchTest batch9 119 batch9Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
