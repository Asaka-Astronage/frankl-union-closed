module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage120 : batchTest batch6 120 batch6Tabs[120] = true := by decide +kernel
theorem batch6Stage121 : batchTest batch6 121 batch6Tabs[121] = true := by decide +kernel
theorem batch6Stage122 : batchTest batch6 122 batch6Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
