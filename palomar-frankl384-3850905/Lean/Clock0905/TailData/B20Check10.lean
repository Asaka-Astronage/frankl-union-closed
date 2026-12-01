module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage80 : batchTest batch20 80 batch20Tabs[80] = true := by decide +kernel
theorem batch20Stage81 : batchTest batch20 81 batch20Tabs[81] = true := by decide +kernel
theorem batch20Stage82 : batchTest batch20 82 batch20Tabs[82] = true := by decide +kernel
theorem batch20Stage83 : batchTest batch20 83 batch20Tabs[83] = true := by decide +kernel
theorem batch20Stage84 : batchTest batch20 84 batch20Tabs[84] = true := by decide +kernel
theorem batch20Stage85 : batchTest batch20 85 batch20Tabs[85] = true := by decide +kernel
theorem batch20Stage86 : batchTest batch20 86 batch20Tabs[86] = true := by decide +kernel
theorem batch20Stage87 : batchTest batch20 87 batch20Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
