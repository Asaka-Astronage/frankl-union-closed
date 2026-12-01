module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage120 : batchTest batch10 120 batch10Tabs[120] = true := by decide +kernel
theorem batch10Stage121 : batchTest batch10 121 batch10Tabs[121] = true := by decide +kernel
theorem batch10Stage122 : batchTest batch10 122 batch10Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
