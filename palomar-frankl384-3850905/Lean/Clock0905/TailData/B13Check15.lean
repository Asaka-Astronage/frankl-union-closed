module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage120 : batchTest batch13 120 batch13Tabs[120] = true := by decide +kernel
theorem batch13Stage121 : batchTest batch13 121 batch13Tabs[121] = true := by decide +kernel
theorem batch13Stage122 : batchTest batch13 122 batch13Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
