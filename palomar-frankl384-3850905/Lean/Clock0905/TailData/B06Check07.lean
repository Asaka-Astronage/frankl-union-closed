module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage56 : batchTest batch6 56 batch6Tabs[56] = true := by decide +kernel
theorem batch6Stage57 : batchTest batch6 57 batch6Tabs[57] = true := by decide +kernel
theorem batch6Stage58 : batchTest batch6 58 batch6Tabs[58] = true := by decide +kernel
theorem batch6Stage59 : batchTest batch6 59 batch6Tabs[59] = true := by decide +kernel
theorem batch6Stage60 : batchTest batch6 60 batch6Tabs[60] = true := by decide +kernel
theorem batch6Stage61 : batchTest batch6 61 batch6Tabs[61] = true := by decide +kernel
theorem batch6Stage62 : batchTest batch6 62 batch6Tabs[62] = true := by decide +kernel
theorem batch6Stage63 : batchTest batch6 63 batch6Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
