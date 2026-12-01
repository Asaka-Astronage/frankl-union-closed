module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage64 : batchTest batch2 64 batch2Tabs[64] = true := by decide +kernel
theorem batch2Stage65 : batchTest batch2 65 batch2Tabs[65] = true := by decide +kernel
theorem batch2Stage66 : batchTest batch2 66 batch2Tabs[66] = true := by decide +kernel
theorem batch2Stage67 : batchTest batch2 67 batch2Tabs[67] = true := by decide +kernel
theorem batch2Stage68 : batchTest batch2 68 batch2Tabs[68] = true := by decide +kernel
theorem batch2Stage69 : batchTest batch2 69 batch2Tabs[69] = true := by decide +kernel
theorem batch2Stage70 : batchTest batch2 70 batch2Tabs[70] = true := by decide +kernel
theorem batch2Stage71 : batchTest batch2 71 batch2Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
