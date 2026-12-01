module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage16 : batchTest batch25 16 batch25Tabs[16] = true := by decide +kernel
theorem batch25Stage17 : batchTest batch25 17 batch25Tabs[17] = true := by decide +kernel
theorem batch25Stage18 : batchTest batch25 18 batch25Tabs[18] = true := by decide +kernel
theorem batch25Stage19 : batchTest batch25 19 batch25Tabs[19] = true := by decide +kernel
theorem batch25Stage20 : batchTest batch25 20 batch25Tabs[20] = true := by decide +kernel
theorem batch25Stage21 : batchTest batch25 21 batch25Tabs[21] = true := by decide +kernel
theorem batch25Stage22 : batchTest batch25 22 batch25Tabs[22] = true := by decide +kernel
theorem batch25Stage23 : batchTest batch25 23 batch25Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
