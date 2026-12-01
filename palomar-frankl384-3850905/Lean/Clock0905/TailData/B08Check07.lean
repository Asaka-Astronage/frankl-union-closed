module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage56 : batchTest batch8 56 batch8Tabs[56] = true := by decide +kernel
theorem batch8Stage57 : batchTest batch8 57 batch8Tabs[57] = true := by decide +kernel
theorem batch8Stage58 : batchTest batch8 58 batch8Tabs[58] = true := by decide +kernel
theorem batch8Stage59 : batchTest batch8 59 batch8Tabs[59] = true := by decide +kernel
theorem batch8Stage60 : batchTest batch8 60 batch8Tabs[60] = true := by decide +kernel
theorem batch8Stage61 : batchTest batch8 61 batch8Tabs[61] = true := by decide +kernel
theorem batch8Stage62 : batchTest batch8 62 batch8Tabs[62] = true := by decide +kernel
theorem batch8Stage63 : batchTest batch8 63 batch8Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
