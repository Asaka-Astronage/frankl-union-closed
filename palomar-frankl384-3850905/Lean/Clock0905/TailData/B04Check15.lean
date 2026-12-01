module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage120 : batchTest batch4 120 batch4Tabs[120] = true := by decide +kernel
theorem batch4Stage121 : batchTest batch4 121 batch4Tabs[121] = true := by decide +kernel
theorem batch4Stage122 : batchTest batch4 122 batch4Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
