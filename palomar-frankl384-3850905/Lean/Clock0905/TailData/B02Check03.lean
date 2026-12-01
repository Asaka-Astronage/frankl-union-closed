module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage24 : batchTest batch2 24 batch2Tabs[24] = true := by decide +kernel
theorem batch2Stage25 : batchTest batch2 25 batch2Tabs[25] = true := by decide +kernel
theorem batch2Stage26 : batchTest batch2 26 batch2Tabs[26] = true := by decide +kernel
theorem batch2Stage27 : batchTest batch2 27 batch2Tabs[27] = true := by decide +kernel
theorem batch2Stage28 : batchTest batch2 28 batch2Tabs[28] = true := by decide +kernel
theorem batch2Stage29 : batchTest batch2 29 batch2Tabs[29] = true := by decide +kernel
theorem batch2Stage30 : batchTest batch2 30 batch2Tabs[30] = true := by decide +kernel
theorem batch2Stage31 : batchTest batch2 31 batch2Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
