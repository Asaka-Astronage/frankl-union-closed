module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage0 : batchTest batch2 0 batch2Tabs[0] = true := by decide +kernel
theorem batch2Stage1 : batchTest batch2 1 batch2Tabs[1] = true := by decide +kernel
theorem batch2Stage2 : batchTest batch2 2 batch2Tabs[2] = true := by decide +kernel
theorem batch2Stage3 : batchTest batch2 3 batch2Tabs[3] = true := by decide +kernel
theorem batch2Stage4 : batchTest batch2 4 batch2Tabs[4] = true := by decide +kernel
theorem batch2Stage5 : batchTest batch2 5 batch2Tabs[5] = true := by decide +kernel
theorem batch2Stage6 : batchTest batch2 6 batch2Tabs[6] = true := by decide +kernel
theorem batch2Stage7 : batchTest batch2 7 batch2Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
