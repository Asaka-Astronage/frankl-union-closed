module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage120 : batchTest batch11 120 batch11Tabs[120] = true := by decide +kernel
theorem batch11Stage121 : batchTest batch11 121 batch11Tabs[121] = true := by decide +kernel
theorem batch11Stage122 : batchTest batch11 122 batch11Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
