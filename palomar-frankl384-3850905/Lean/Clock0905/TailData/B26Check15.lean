module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage120 : batchTest batch26 120 batch26Tabs[120] = true := by decide +kernel
theorem batch26Stage121 : batchTest batch26 121 batch26Tabs[121] = true := by decide +kernel
theorem batch26Stage122 : batchTest batch26 122 batch26Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
