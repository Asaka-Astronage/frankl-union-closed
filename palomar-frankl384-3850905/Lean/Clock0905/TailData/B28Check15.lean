module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage120 : batchTest batch28 120 batch28Tabs[120] = true := by decide +kernel
theorem batch28Stage121 : batchTest batch28 121 batch28Tabs[121] = true := by decide +kernel
theorem batch28Stage122 : batchTest batch28 122 batch28Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
