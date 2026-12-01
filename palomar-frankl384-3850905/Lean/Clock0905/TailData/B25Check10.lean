module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage80 : batchTest batch25 80 batch25Tabs[80] = true := by decide +kernel
theorem batch25Stage81 : batchTest batch25 81 batch25Tabs[81] = true := by decide +kernel
theorem batch25Stage82 : batchTest batch25 82 batch25Tabs[82] = true := by decide +kernel
theorem batch25Stage83 : batchTest batch25 83 batch25Tabs[83] = true := by decide +kernel
theorem batch25Stage84 : batchTest batch25 84 batch25Tabs[84] = true := by decide +kernel
theorem batch25Stage85 : batchTest batch25 85 batch25Tabs[85] = true := by decide +kernel
theorem batch25Stage86 : batchTest batch25 86 batch25Tabs[86] = true := by decide +kernel
theorem batch25Stage87 : batchTest batch25 87 batch25Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
