module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage56 : batchTest batch4 56 batch4Tabs[56] = true := by decide +kernel
theorem batch4Stage57 : batchTest batch4 57 batch4Tabs[57] = true := by decide +kernel
theorem batch4Stage58 : batchTest batch4 58 batch4Tabs[58] = true := by decide +kernel
theorem batch4Stage59 : batchTest batch4 59 batch4Tabs[59] = true := by decide +kernel
theorem batch4Stage60 : batchTest batch4 60 batch4Tabs[60] = true := by decide +kernel
theorem batch4Stage61 : batchTest batch4 61 batch4Tabs[61] = true := by decide +kernel
theorem batch4Stage62 : batchTest batch4 62 batch4Tabs[62] = true := by decide +kernel
theorem batch4Stage63 : batchTest batch4 63 batch4Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
