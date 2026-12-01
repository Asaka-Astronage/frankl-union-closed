module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage80 : batchTest batch23 80 batch23Tabs[80] = true := by decide +kernel
theorem batch23Stage81 : batchTest batch23 81 batch23Tabs[81] = true := by decide +kernel
theorem batch23Stage82 : batchTest batch23 82 batch23Tabs[82] = true := by decide +kernel
theorem batch23Stage83 : batchTest batch23 83 batch23Tabs[83] = true := by decide +kernel
theorem batch23Stage84 : batchTest batch23 84 batch23Tabs[84] = true := by decide +kernel
theorem batch23Stage85 : batchTest batch23 85 batch23Tabs[85] = true := by decide +kernel
theorem batch23Stage86 : batchTest batch23 86 batch23Tabs[86] = true := by decide +kernel
theorem batch23Stage87 : batchTest batch23 87 batch23Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
