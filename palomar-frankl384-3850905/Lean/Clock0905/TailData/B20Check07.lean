module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage56 : batchTest batch20 56 batch20Tabs[56] = true := by decide +kernel
theorem batch20Stage57 : batchTest batch20 57 batch20Tabs[57] = true := by decide +kernel
theorem batch20Stage58 : batchTest batch20 58 batch20Tabs[58] = true := by decide +kernel
theorem batch20Stage59 : batchTest batch20 59 batch20Tabs[59] = true := by decide +kernel
theorem batch20Stage60 : batchTest batch20 60 batch20Tabs[60] = true := by decide +kernel
theorem batch20Stage61 : batchTest batch20 61 batch20Tabs[61] = true := by decide +kernel
theorem batch20Stage62 : batchTest batch20 62 batch20Tabs[62] = true := by decide +kernel
theorem batch20Stage63 : batchTest batch20 63 batch20Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
