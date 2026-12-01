module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage120 : batchTest batch29 120 batch29Tabs[120] = true := by decide +kernel
theorem batch29Stage121 : batchTest batch29 121 batch29Tabs[121] = true := by decide +kernel
theorem batch29Stage122 : batchTest batch29 122 batch29Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
