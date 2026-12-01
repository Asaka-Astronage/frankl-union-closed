module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage56 : batchTest batch25 56 batch25Tabs[56] = true := by decide +kernel
theorem batch25Stage57 : batchTest batch25 57 batch25Tabs[57] = true := by decide +kernel
theorem batch25Stage58 : batchTest batch25 58 batch25Tabs[58] = true := by decide +kernel
theorem batch25Stage59 : batchTest batch25 59 batch25Tabs[59] = true := by decide +kernel
theorem batch25Stage60 : batchTest batch25 60 batch25Tabs[60] = true := by decide +kernel
theorem batch25Stage61 : batchTest batch25 61 batch25Tabs[61] = true := by decide +kernel
theorem batch25Stage62 : batchTest batch25 62 batch25Tabs[62] = true := by decide +kernel
theorem batch25Stage63 : batchTest batch25 63 batch25Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
