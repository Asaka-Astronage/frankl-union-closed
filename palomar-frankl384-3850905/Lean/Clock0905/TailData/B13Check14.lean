module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage112 : batchTest batch13 112 batch13Tabs[112] = true := by decide +kernel
theorem batch13Stage113 : batchTest batch13 113 batch13Tabs[113] = true := by decide +kernel
theorem batch13Stage114 : batchTest batch13 114 batch13Tabs[114] = true := by decide +kernel
theorem batch13Stage115 : batchTest batch13 115 batch13Tabs[115] = true := by decide +kernel
theorem batch13Stage116 : batchTest batch13 116 batch13Tabs[116] = true := by decide +kernel
theorem batch13Stage117 : batchTest batch13 117 batch13Tabs[117] = true := by decide +kernel
theorem batch13Stage118 : batchTest batch13 118 batch13Tabs[118] = true := by decide +kernel
theorem batch13Stage119 : batchTest batch13 119 batch13Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
