module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage56 : batchTest batch10 56 batch10Tabs[56] = true := by decide +kernel
theorem batch10Stage57 : batchTest batch10 57 batch10Tabs[57] = true := by decide +kernel
theorem batch10Stage58 : batchTest batch10 58 batch10Tabs[58] = true := by decide +kernel
theorem batch10Stage59 : batchTest batch10 59 batch10Tabs[59] = true := by decide +kernel
theorem batch10Stage60 : batchTest batch10 60 batch10Tabs[60] = true := by decide +kernel
theorem batch10Stage61 : batchTest batch10 61 batch10Tabs[61] = true := by decide +kernel
theorem batch10Stage62 : batchTest batch10 62 batch10Tabs[62] = true := by decide +kernel
theorem batch10Stage63 : batchTest batch10 63 batch10Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
