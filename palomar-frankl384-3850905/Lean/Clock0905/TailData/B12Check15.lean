module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage120 : batchTest batch12 120 batch12Tabs[120] = true := by decide +kernel
theorem batch12Stage121 : batchTest batch12 121 batch12Tabs[121] = true := by decide +kernel
theorem batch12Stage122 : batchTest batch12 122 batch12Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
