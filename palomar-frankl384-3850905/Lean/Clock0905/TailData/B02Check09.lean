module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage72 : batchTest batch2 72 batch2Tabs[72] = true := by decide +kernel
theorem batch2Stage73 : batchTest batch2 73 batch2Tabs[73] = true := by decide +kernel
theorem batch2Stage74 : batchTest batch2 74 batch2Tabs[74] = true := by decide +kernel
theorem batch2Stage75 : batchTest batch2 75 batch2Tabs[75] = true := by decide +kernel
theorem batch2Stage76 : batchTest batch2 76 batch2Tabs[76] = true := by decide +kernel
theorem batch2Stage77 : batchTest batch2 77 batch2Tabs[77] = true := by decide +kernel
theorem batch2Stage78 : batchTest batch2 78 batch2Tabs[78] = true := by decide +kernel
theorem batch2Stage79 : batchTest batch2 79 batch2Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
