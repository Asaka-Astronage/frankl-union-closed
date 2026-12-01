module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage120 : batchTest batch15 120 batch15Tabs[120] = true := by decide +kernel
theorem batch15Stage121 : batchTest batch15 121 batch15Tabs[121] = true := by decide +kernel
theorem batch15Stage122 : batchTest batch15 122 batch15Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
