module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage112 : batchTest batch26 112 batch26Tabs[112] = true := by decide +kernel
theorem batch26Stage113 : batchTest batch26 113 batch26Tabs[113] = true := by decide +kernel
theorem batch26Stage114 : batchTest batch26 114 batch26Tabs[114] = true := by decide +kernel
theorem batch26Stage115 : batchTest batch26 115 batch26Tabs[115] = true := by decide +kernel
theorem batch26Stage116 : batchTest batch26 116 batch26Tabs[116] = true := by decide +kernel
theorem batch26Stage117 : batchTest batch26 117 batch26Tabs[117] = true := by decide +kernel
theorem batch26Stage118 : batchTest batch26 118 batch26Tabs[118] = true := by decide +kernel
theorem batch26Stage119 : batchTest batch26 119 batch26Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
