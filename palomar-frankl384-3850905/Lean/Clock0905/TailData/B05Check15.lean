module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage120 : batchTest batch5 120 batch5Tabs[120] = true := by decide +kernel
theorem batch5Stage121 : batchTest batch5 121 batch5Tabs[121] = true := by decide +kernel
theorem batch5Stage122 : batchTest batch5 122 batch5Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
