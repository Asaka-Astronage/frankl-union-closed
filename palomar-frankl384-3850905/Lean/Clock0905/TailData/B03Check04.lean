module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage32 : batchTest batch3 32 batch3Tabs[32] = true := by decide +kernel
theorem batch3Stage33 : batchTest batch3 33 batch3Tabs[33] = true := by decide +kernel
theorem batch3Stage34 : batchTest batch3 34 batch3Tabs[34] = true := by decide +kernel
theorem batch3Stage35 : batchTest batch3 35 batch3Tabs[35] = true := by decide +kernel
theorem batch3Stage36 : batchTest batch3 36 batch3Tabs[36] = true := by decide +kernel
theorem batch3Stage37 : batchTest batch3 37 batch3Tabs[37] = true := by decide +kernel
theorem batch3Stage38 : batchTest batch3 38 batch3Tabs[38] = true := by decide +kernel
theorem batch3Stage39 : batchTest batch3 39 batch3Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
