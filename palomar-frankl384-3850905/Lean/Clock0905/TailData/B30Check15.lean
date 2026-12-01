module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage120 : batchTest batch30 120 batch30Tabs[120] = true := by decide +kernel
theorem batch30Stage121 : batchTest batch30 121 batch30Tabs[121] = true := by decide +kernel
theorem batch30Stage122 : batchTest batch30 122 batch30Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
