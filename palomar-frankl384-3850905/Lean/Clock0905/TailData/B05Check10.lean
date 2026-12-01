module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage80 : batchTest batch5 80 batch5Tabs[80] = true := by decide +kernel
theorem batch5Stage81 : batchTest batch5 81 batch5Tabs[81] = true := by decide +kernel
theorem batch5Stage82 : batchTest batch5 82 batch5Tabs[82] = true := by decide +kernel
theorem batch5Stage83 : batchTest batch5 83 batch5Tabs[83] = true := by decide +kernel
theorem batch5Stage84 : batchTest batch5 84 batch5Tabs[84] = true := by decide +kernel
theorem batch5Stage85 : batchTest batch5 85 batch5Tabs[85] = true := by decide +kernel
theorem batch5Stage86 : batchTest batch5 86 batch5Tabs[86] = true := by decide +kernel
theorem batch5Stage87 : batchTest batch5 87 batch5Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
