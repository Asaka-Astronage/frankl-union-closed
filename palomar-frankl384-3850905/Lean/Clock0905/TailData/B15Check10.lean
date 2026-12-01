module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage80 : batchTest batch15 80 batch15Tabs[80] = true := by decide +kernel
theorem batch15Stage81 : batchTest batch15 81 batch15Tabs[81] = true := by decide +kernel
theorem batch15Stage82 : batchTest batch15 82 batch15Tabs[82] = true := by decide +kernel
theorem batch15Stage83 : batchTest batch15 83 batch15Tabs[83] = true := by decide +kernel
theorem batch15Stage84 : batchTest batch15 84 batch15Tabs[84] = true := by decide +kernel
theorem batch15Stage85 : batchTest batch15 85 batch15Tabs[85] = true := by decide +kernel
theorem batch15Stage86 : batchTest batch15 86 batch15Tabs[86] = true := by decide +kernel
theorem batch15Stage87 : batchTest batch15 87 batch15Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
