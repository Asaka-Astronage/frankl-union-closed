module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage56 : batchTest batch21 56 batch21Tabs[56] = true := by decide +kernel
theorem batch21Stage57 : batchTest batch21 57 batch21Tabs[57] = true := by decide +kernel
theorem batch21Stage58 : batchTest batch21 58 batch21Tabs[58] = true := by decide +kernel
theorem batch21Stage59 : batchTest batch21 59 batch21Tabs[59] = true := by decide +kernel
theorem batch21Stage60 : batchTest batch21 60 batch21Tabs[60] = true := by decide +kernel
theorem batch21Stage61 : batchTest batch21 61 batch21Tabs[61] = true := by decide +kernel
theorem batch21Stage62 : batchTest batch21 62 batch21Tabs[62] = true := by decide +kernel
theorem batch21Stage63 : batchTest batch21 63 batch21Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
