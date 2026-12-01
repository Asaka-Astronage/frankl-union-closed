module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage56 : batchTest batch18 56 batch18Tabs[56] = true := by decide +kernel
theorem batch18Stage57 : batchTest batch18 57 batch18Tabs[57] = true := by decide +kernel
theorem batch18Stage58 : batchTest batch18 58 batch18Tabs[58] = true := by decide +kernel
theorem batch18Stage59 : batchTest batch18 59 batch18Tabs[59] = true := by decide +kernel
theorem batch18Stage60 : batchTest batch18 60 batch18Tabs[60] = true := by decide +kernel
theorem batch18Stage61 : batchTest batch18 61 batch18Tabs[61] = true := by decide +kernel
theorem batch18Stage62 : batchTest batch18 62 batch18Tabs[62] = true := by decide +kernel
theorem batch18Stage63 : batchTest batch18 63 batch18Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
