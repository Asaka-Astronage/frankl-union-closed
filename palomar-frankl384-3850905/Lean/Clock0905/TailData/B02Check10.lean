module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage80 : batchTest batch2 80 batch2Tabs[80] = true := by decide +kernel
theorem batch2Stage81 : batchTest batch2 81 batch2Tabs[81] = true := by decide +kernel
theorem batch2Stage82 : batchTest batch2 82 batch2Tabs[82] = true := by decide +kernel
theorem batch2Stage83 : batchTest batch2 83 batch2Tabs[83] = true := by decide +kernel
theorem batch2Stage84 : batchTest batch2 84 batch2Tabs[84] = true := by decide +kernel
theorem batch2Stage85 : batchTest batch2 85 batch2Tabs[85] = true := by decide +kernel
theorem batch2Stage86 : batchTest batch2 86 batch2Tabs[86] = true := by decide +kernel
theorem batch2Stage87 : batchTest batch2 87 batch2Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
