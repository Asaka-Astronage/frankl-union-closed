module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage80 : batchTest batch4 80 batch4Tabs[80] = true := by decide +kernel
theorem batch4Stage81 : batchTest batch4 81 batch4Tabs[81] = true := by decide +kernel
theorem batch4Stage82 : batchTest batch4 82 batch4Tabs[82] = true := by decide +kernel
theorem batch4Stage83 : batchTest batch4 83 batch4Tabs[83] = true := by decide +kernel
theorem batch4Stage84 : batchTest batch4 84 batch4Tabs[84] = true := by decide +kernel
theorem batch4Stage85 : batchTest batch4 85 batch4Tabs[85] = true := by decide +kernel
theorem batch4Stage86 : batchTest batch4 86 batch4Tabs[86] = true := by decide +kernel
theorem batch4Stage87 : batchTest batch4 87 batch4Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
