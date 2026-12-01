module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage80 : batchTest batch10 80 batch10Tabs[80] = true := by decide +kernel
theorem batch10Stage81 : batchTest batch10 81 batch10Tabs[81] = true := by decide +kernel
theorem batch10Stage82 : batchTest batch10 82 batch10Tabs[82] = true := by decide +kernel
theorem batch10Stage83 : batchTest batch10 83 batch10Tabs[83] = true := by decide +kernel
theorem batch10Stage84 : batchTest batch10 84 batch10Tabs[84] = true := by decide +kernel
theorem batch10Stage85 : batchTest batch10 85 batch10Tabs[85] = true := by decide +kernel
theorem batch10Stage86 : batchTest batch10 86 batch10Tabs[86] = true := by decide +kernel
theorem batch10Stage87 : batchTest batch10 87 batch10Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
