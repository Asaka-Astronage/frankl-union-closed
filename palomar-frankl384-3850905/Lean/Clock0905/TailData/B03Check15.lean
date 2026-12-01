module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage120 : batchTest batch3 120 batch3Tabs[120] = true := by decide +kernel
theorem batch3Stage121 : batchTest batch3 121 batch3Tabs[121] = true := by decide +kernel
theorem batch3Stage122 : batchTest batch3 122 batch3Tabs[122] = true := by decide +kernel

end Frankl.Clock0905.Data
