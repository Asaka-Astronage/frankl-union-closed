module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage80 : batchTest batch14 80 batch14Tabs[80] = true := by decide +kernel
theorem batch14Stage81 : batchTest batch14 81 batch14Tabs[81] = true := by decide +kernel
theorem batch14Stage82 : batchTest batch14 82 batch14Tabs[82] = true := by decide +kernel
theorem batch14Stage83 : batchTest batch14 83 batch14Tabs[83] = true := by decide +kernel
theorem batch14Stage84 : batchTest batch14 84 batch14Tabs[84] = true := by decide +kernel
theorem batch14Stage85 : batchTest batch14 85 batch14Tabs[85] = true := by decide +kernel
theorem batch14Stage86 : batchTest batch14 86 batch14Tabs[86] = true := by decide +kernel
theorem batch14Stage87 : batchTest batch14 87 batch14Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
