module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage56 : batchTest batch2 56 batch2Tabs[56] = true := by decide +kernel
theorem batch2Stage57 : batchTest batch2 57 batch2Tabs[57] = true := by decide +kernel
theorem batch2Stage58 : batchTest batch2 58 batch2Tabs[58] = true := by decide +kernel
theorem batch2Stage59 : batchTest batch2 59 batch2Tabs[59] = true := by decide +kernel
theorem batch2Stage60 : batchTest batch2 60 batch2Tabs[60] = true := by decide +kernel
theorem batch2Stage61 : batchTest batch2 61 batch2Tabs[61] = true := by decide +kernel
theorem batch2Stage62 : batchTest batch2 62 batch2Tabs[62] = true := by decide +kernel
theorem batch2Stage63 : batchTest batch2 63 batch2Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
