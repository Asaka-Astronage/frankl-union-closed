module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage80 : batchTest batch28 80 batch28Tabs[80] = true := by decide +kernel
theorem batch28Stage81 : batchTest batch28 81 batch28Tabs[81] = true := by decide +kernel
theorem batch28Stage82 : batchTest batch28 82 batch28Tabs[82] = true := by decide +kernel
theorem batch28Stage83 : batchTest batch28 83 batch28Tabs[83] = true := by decide +kernel
theorem batch28Stage84 : batchTest batch28 84 batch28Tabs[84] = true := by decide +kernel
theorem batch28Stage85 : batchTest batch28 85 batch28Tabs[85] = true := by decide +kernel
theorem batch28Stage86 : batchTest batch28 86 batch28Tabs[86] = true := by decide +kernel
theorem batch28Stage87 : batchTest batch28 87 batch28Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
