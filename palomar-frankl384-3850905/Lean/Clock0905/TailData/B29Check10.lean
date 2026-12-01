module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage80 : batchTest batch29 80 batch29Tabs[80] = true := by decide +kernel
theorem batch29Stage81 : batchTest batch29 81 batch29Tabs[81] = true := by decide +kernel
theorem batch29Stage82 : batchTest batch29 82 batch29Tabs[82] = true := by decide +kernel
theorem batch29Stage83 : batchTest batch29 83 batch29Tabs[83] = true := by decide +kernel
theorem batch29Stage84 : batchTest batch29 84 batch29Tabs[84] = true := by decide +kernel
theorem batch29Stage85 : batchTest batch29 85 batch29Tabs[85] = true := by decide +kernel
theorem batch29Stage86 : batchTest batch29 86 batch29Tabs[86] = true := by decide +kernel
theorem batch29Stage87 : batchTest batch29 87 batch29Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
