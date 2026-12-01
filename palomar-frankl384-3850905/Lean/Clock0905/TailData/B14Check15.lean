module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage120 : batchTest batch14 120 batch14Tabs[120] = true := by decide +kernel
theorem batch14Stage121 : batchTest batch14 121 batch14Tabs[121] = true := by decide +kernel
theorem batch14Stage122 : batchTest batch14 122 batch14Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
