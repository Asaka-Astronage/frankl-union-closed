module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage112 : batchTest batch3 112 batch3Tabs[112] = true := by decide +kernel
theorem batch3Stage113 : batchTest batch3 113 batch3Tabs[113] = true := by decide +kernel
theorem batch3Stage114 : batchTest batch3 114 batch3Tabs[114] = true := by decide +kernel
theorem batch3Stage115 : batchTest batch3 115 batch3Tabs[115] = true := by decide +kernel
theorem batch3Stage116 : batchTest batch3 116 batch3Tabs[116] = true := by decide +kernel
theorem batch3Stage117 : batchTest batch3 117 batch3Tabs[117] = true := by decide +kernel
theorem batch3Stage118 : batchTest batch3 118 batch3Tabs[118] = true := by decide +kernel
theorem batch3Stage119 : batchTest batch3 119 batch3Tabs[119] = true := by decide +kernel

end Frankl.Clock0905.Data
