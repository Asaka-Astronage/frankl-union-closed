module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage80 : batchTest batch21 80 batch21Tabs[80] = true := by decide +kernel
theorem batch21Stage81 : batchTest batch21 81 batch21Tabs[81] = true := by decide +kernel
theorem batch21Stage82 : batchTest batch21 82 batch21Tabs[82] = true := by decide +kernel
theorem batch21Stage83 : batchTest batch21 83 batch21Tabs[83] = true := by decide +kernel
theorem batch21Stage84 : batchTest batch21 84 batch21Tabs[84] = true := by decide +kernel
theorem batch21Stage85 : batchTest batch21 85 batch21Tabs[85] = true := by decide +kernel
theorem batch21Stage86 : batchTest batch21 86 batch21Tabs[86] = true := by decide +kernel
theorem batch21Stage87 : batchTest batch21 87 batch21Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
