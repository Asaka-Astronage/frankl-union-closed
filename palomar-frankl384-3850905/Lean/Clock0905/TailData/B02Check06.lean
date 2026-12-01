module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage48 : batchTest batch2 48 batch2Tabs[48] = true := by decide +kernel
theorem batch2Stage49 : batchTest batch2 49 batch2Tabs[49] = true := by decide +kernel
theorem batch2Stage50 : batchTest batch2 50 batch2Tabs[50] = true := by decide +kernel
theorem batch2Stage51 : batchTest batch2 51 batch2Tabs[51] = true := by decide +kernel
theorem batch2Stage52 : batchTest batch2 52 batch2Tabs[52] = true := by decide +kernel
theorem batch2Stage53 : batchTest batch2 53 batch2Tabs[53] = true := by decide +kernel
theorem batch2Stage54 : batchTest batch2 54 batch2Tabs[54] = true := by decide +kernel
theorem batch2Stage55 : batchTest batch2 55 batch2Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
