module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage120 : batchTest batch27 120 batch27Tabs[120] = true := by decide +kernel
theorem batch27Stage121 : batchTest batch27 121 batch27Tabs[121] = true := by decide +kernel
theorem batch27Stage122 : batchTest batch27 122 batch27Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
