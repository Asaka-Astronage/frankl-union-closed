module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage120 : batchTest batch1 120 batch1Tabs[120] = true := by decide +kernel
theorem batch1Stage121 : batchTest batch1 121 batch1Tabs[121] = true := by decide +kernel
theorem batch1Stage122 : batchTest batch1 122 batch1Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
