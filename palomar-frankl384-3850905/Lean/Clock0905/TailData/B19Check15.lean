module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage120 : batchTest batch19 120 batch19Tabs[120] = true := by decide +kernel
theorem batch19Stage121 : batchTest batch19 121 batch19Tabs[121] = true := by decide +kernel
theorem batch19Stage122 : batchTest batch19 122 batch19Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
