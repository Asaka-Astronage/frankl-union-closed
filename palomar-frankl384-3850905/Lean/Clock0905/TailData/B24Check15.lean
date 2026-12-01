module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage120 : batchTest batch24 120 batch24Tabs[120] = true := by decide +kernel
theorem batch24Stage121 : batchTest batch24 121 batch24Tabs[121] = true := by decide +kernel
theorem batch24Stage122 : batchTest batch24 122 batch24Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
