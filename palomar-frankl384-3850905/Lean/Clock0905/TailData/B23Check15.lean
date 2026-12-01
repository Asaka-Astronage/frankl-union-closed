module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage120 : batchTest batch23 120 batch23Tabs[120] = true := by decide +kernel
theorem batch23Stage121 : batchTest batch23 121 batch23Tabs[121] = true := by decide +kernel
theorem batch23Stage122 : batchTest batch23 122 batch23Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
