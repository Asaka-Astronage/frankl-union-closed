module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage16 : batchTest batch2 16 batch2Tabs[16] = true := by decide +kernel
theorem batch2Stage17 : batchTest batch2 17 batch2Tabs[17] = true := by decide +kernel
theorem batch2Stage18 : batchTest batch2 18 batch2Tabs[18] = true := by decide +kernel
theorem batch2Stage19 : batchTest batch2 19 batch2Tabs[19] = true := by decide +kernel
theorem batch2Stage20 : batchTest batch2 20 batch2Tabs[20] = true := by decide +kernel
theorem batch2Stage21 : batchTest batch2 21 batch2Tabs[21] = true := by decide +kernel
theorem batch2Stage22 : batchTest batch2 22 batch2Tabs[22] = true := by decide +kernel
theorem batch2Stage23 : batchTest batch2 23 batch2Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
