module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage120 : batchTest batch21 120 batch21Tabs[120] = true := by decide +kernel
theorem batch21Stage121 : batchTest batch21 121 batch21Tabs[121] = true := by decide +kernel
theorem batch21Stage122 : batchTest batch21 122 batch21Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
