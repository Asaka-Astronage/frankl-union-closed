module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage80 : batchTest batch24 80 batch24Tabs[80] = true := by decide +kernel
theorem batch24Stage81 : batchTest batch24 81 batch24Tabs[81] = true := by decide +kernel
theorem batch24Stage82 : batchTest batch24 82 batch24Tabs[82] = true := by decide +kernel
theorem batch24Stage83 : batchTest batch24 83 batch24Tabs[83] = true := by decide +kernel
theorem batch24Stage84 : batchTest batch24 84 batch24Tabs[84] = true := by decide +kernel
theorem batch24Stage85 : batchTest batch24 85 batch24Tabs[85] = true := by decide +kernel
theorem batch24Stage86 : batchTest batch24 86 batch24Tabs[86] = true := by decide +kernel
theorem batch24Stage87 : batchTest batch24 87 batch24Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
