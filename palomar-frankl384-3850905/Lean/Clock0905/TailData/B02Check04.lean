module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage32 : batchTest batch2 32 batch2Tabs[32] = true := by decide +kernel
theorem batch2Stage33 : batchTest batch2 33 batch2Tabs[33] = true := by decide +kernel
theorem batch2Stage34 : batchTest batch2 34 batch2Tabs[34] = true := by decide +kernel
theorem batch2Stage35 : batchTest batch2 35 batch2Tabs[35] = true := by decide +kernel
theorem batch2Stage36 : batchTest batch2 36 batch2Tabs[36] = true := by decide +kernel
theorem batch2Stage37 : batchTest batch2 37 batch2Tabs[37] = true := by decide +kernel
theorem batch2Stage38 : batchTest batch2 38 batch2Tabs[38] = true := by decide +kernel
theorem batch2Stage39 : batchTest batch2 39 batch2Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
