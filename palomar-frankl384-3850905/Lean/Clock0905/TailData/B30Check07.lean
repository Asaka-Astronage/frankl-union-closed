module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage56 : batchTest batch30 56 batch30Tabs[56] = true := by decide +kernel
theorem batch30Stage57 : batchTest batch30 57 batch30Tabs[57] = true := by decide +kernel
theorem batch30Stage58 : batchTest batch30 58 batch30Tabs[58] = true := by decide +kernel
theorem batch30Stage59 : batchTest batch30 59 batch30Tabs[59] = true := by decide +kernel
theorem batch30Stage60 : batchTest batch30 60 batch30Tabs[60] = true := by decide +kernel
theorem batch30Stage61 : batchTest batch30 61 batch30Tabs[61] = true := by decide +kernel
theorem batch30Stage62 : batchTest batch30 62 batch30Tabs[62] = true := by decide +kernel
theorem batch30Stage63 : batchTest batch30 63 batch30Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
