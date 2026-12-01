module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage120 : batchTest batch9 120 batch9Tabs[120] = true := by decide +kernel
theorem batch9Stage121 : batchTest batch9 121 batch9Tabs[121] = true := by decide +kernel
theorem batch9Stage122 : batchTest batch9 122 batch9Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
