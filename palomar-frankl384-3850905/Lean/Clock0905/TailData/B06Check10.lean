module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage80 : batchTest batch6 80 batch6Tabs[80] = true := by decide +kernel
theorem batch6Stage81 : batchTest batch6 81 batch6Tabs[81] = true := by decide +kernel
theorem batch6Stage82 : batchTest batch6 82 batch6Tabs[82] = true := by decide +kernel
theorem batch6Stage83 : batchTest batch6 83 batch6Tabs[83] = true := by decide +kernel
theorem batch6Stage84 : batchTest batch6 84 batch6Tabs[84] = true := by decide +kernel
theorem batch6Stage85 : batchTest batch6 85 batch6Tabs[85] = true := by decide +kernel
theorem batch6Stage86 : batchTest batch6 86 batch6Tabs[86] = true := by decide +kernel
theorem batch6Stage87 : batchTest batch6 87 batch6Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
