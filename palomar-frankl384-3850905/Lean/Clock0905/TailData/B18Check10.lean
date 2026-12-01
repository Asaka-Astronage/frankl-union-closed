module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage80 : batchTest batch18 80 batch18Tabs[80] = true := by decide +kernel
theorem batch18Stage81 : batchTest batch18 81 batch18Tabs[81] = true := by decide +kernel
theorem batch18Stage82 : batchTest batch18 82 batch18Tabs[82] = true := by decide +kernel
theorem batch18Stage83 : batchTest batch18 83 batch18Tabs[83] = true := by decide +kernel
theorem batch18Stage84 : batchTest batch18 84 batch18Tabs[84] = true := by decide +kernel
theorem batch18Stage85 : batchTest batch18 85 batch18Tabs[85] = true := by decide +kernel
theorem batch18Stage86 : batchTest batch18 86 batch18Tabs[86] = true := by decide +kernel
theorem batch18Stage87 : batchTest batch18 87 batch18Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
