module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage40 : batchTest batch2 40 batch2Tabs[40] = true := by decide +kernel
theorem batch2Stage41 : batchTest batch2 41 batch2Tabs[41] = true := by decide +kernel
theorem batch2Stage42 : batchTest batch2 42 batch2Tabs[42] = true := by decide +kernel
theorem batch2Stage43 : batchTest batch2 43 batch2Tabs[43] = true := by decide +kernel
theorem batch2Stage44 : batchTest batch2 44 batch2Tabs[44] = true := by decide +kernel
theorem batch2Stage45 : batchTest batch2 45 batch2Tabs[45] = true := by decide +kernel
theorem batch2Stage46 : batchTest batch2 46 batch2Tabs[46] = true := by decide +kernel
theorem batch2Stage47 : batchTest batch2 47 batch2Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
