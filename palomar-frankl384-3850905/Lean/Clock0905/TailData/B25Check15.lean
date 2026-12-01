module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage120 : batchTest batch25 120 batch25Tabs[120] = true := by decide +kernel
theorem batch25Stage121 : batchTest batch25 121 batch25Tabs[121] = true := by decide +kernel
theorem batch25Stage122 : batchTest batch25 122 batch25Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
