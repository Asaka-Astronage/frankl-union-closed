module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage80 : batchTest batch22 80 batch22Tabs[80] = true := by decide +kernel
theorem batch22Stage81 : batchTest batch22 81 batch22Tabs[81] = true := by decide +kernel
theorem batch22Stage82 : batchTest batch22 82 batch22Tabs[82] = true := by decide +kernel
theorem batch22Stage83 : batchTest batch22 83 batch22Tabs[83] = true := by decide +kernel
theorem batch22Stage84 : batchTest batch22 84 batch22Tabs[84] = true := by decide +kernel
theorem batch22Stage85 : batchTest batch22 85 batch22Tabs[85] = true := by decide +kernel
theorem batch22Stage86 : batchTest batch22 86 batch22Tabs[86] = true := by decide +kernel
theorem batch22Stage87 : batchTest batch22 87 batch22Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
