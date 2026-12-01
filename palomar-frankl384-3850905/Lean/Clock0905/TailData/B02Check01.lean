module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage8 : batchTest batch2 8 batch2Tabs[8] = true := by decide +kernel
theorem batch2Stage9 : batchTest batch2 9 batch2Tabs[9] = true := by decide +kernel
theorem batch2Stage10 : batchTest batch2 10 batch2Tabs[10] = true := by decide +kernel
theorem batch2Stage11 : batchTest batch2 11 batch2Tabs[11] = true := by decide +kernel
theorem batch2Stage12 : batchTest batch2 12 batch2Tabs[12] = true := by decide +kernel
theorem batch2Stage13 : batchTest batch2 13 batch2Tabs[13] = true := by decide +kernel
theorem batch2Stage14 : batchTest batch2 14 batch2Tabs[14] = true := by decide +kernel
theorem batch2Stage15 : batchTest batch2 15 batch2Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
