module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage120 : batchTest batch16 120 batch16Tabs[120] = true := by decide +kernel
theorem batch16Stage121 : batchTest batch16 121 batch16Tabs[121] = true := by decide +kernel
theorem batch16Stage122 : batchTest batch16 122 batch16Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
