module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage120 : batchTest batch22 120 batch22Tabs[120] = true := by decide +kernel
theorem batch22Stage121 : batchTest batch22 121 batch22Tabs[121] = true := by decide +kernel
theorem batch22Stage122 : batchTest batch22 122 batch22Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
