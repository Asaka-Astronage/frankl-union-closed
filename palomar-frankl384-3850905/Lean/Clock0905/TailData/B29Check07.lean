module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage56 : batchTest batch29 56 batch29Tabs[56] = true := by decide +kernel
theorem batch29Stage57 : batchTest batch29 57 batch29Tabs[57] = true := by decide +kernel
theorem batch29Stage58 : batchTest batch29 58 batch29Tabs[58] = true := by decide +kernel
theorem batch29Stage59 : batchTest batch29 59 batch29Tabs[59] = true := by decide +kernel
theorem batch29Stage60 : batchTest batch29 60 batch29Tabs[60] = true := by decide +kernel
theorem batch29Stage61 : batchTest batch29 61 batch29Tabs[61] = true := by decide +kernel
theorem batch29Stage62 : batchTest batch29 62 batch29Tabs[62] = true := by decide +kernel
theorem batch29Stage63 : batchTest batch29 63 batch29Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
