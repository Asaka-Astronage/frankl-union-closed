module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage56 : batchTest batch24 56 batch24Tabs[56] = true := by decide +kernel
theorem batch24Stage57 : batchTest batch24 57 batch24Tabs[57] = true := by decide +kernel
theorem batch24Stage58 : batchTest batch24 58 batch24Tabs[58] = true := by decide +kernel
theorem batch24Stage59 : batchTest batch24 59 batch24Tabs[59] = true := by decide +kernel
theorem batch24Stage60 : batchTest batch24 60 batch24Tabs[60] = true := by decide +kernel
theorem batch24Stage61 : batchTest batch24 61 batch24Tabs[61] = true := by decide +kernel
theorem batch24Stage62 : batchTest batch24 62 batch24Tabs[62] = true := by decide +kernel
theorem batch24Stage63 : batchTest batch24 63 batch24Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
