module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage80 : batchTest batch8 80 batch8Tabs[80] = true := by decide +kernel
theorem batch8Stage81 : batchTest batch8 81 batch8Tabs[81] = true := by decide +kernel
theorem batch8Stage82 : batchTest batch8 82 batch8Tabs[82] = true := by decide +kernel
theorem batch8Stage83 : batchTest batch8 83 batch8Tabs[83] = true := by decide +kernel
theorem batch8Stage84 : batchTest batch8 84 batch8Tabs[84] = true := by decide +kernel
theorem batch8Stage85 : batchTest batch8 85 batch8Tabs[85] = true := by decide +kernel
theorem batch8Stage86 : batchTest batch8 86 batch8Tabs[86] = true := by decide +kernel
theorem batch8Stage87 : batchTest batch8 87 batch8Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
