module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage24 : batchTest batch25 24 batch25Tabs[24] = true := by decide +kernel
theorem batch25Stage25 : batchTest batch25 25 batch25Tabs[25] = true := by decide +kernel
theorem batch25Stage26 : batchTest batch25 26 batch25Tabs[26] = true := by decide +kernel
theorem batch25Stage27 : batchTest batch25 27 batch25Tabs[27] = true := by decide +kernel
theorem batch25Stage28 : batchTest batch25 28 batch25Tabs[28] = true := by decide +kernel
theorem batch25Stage29 : batchTest batch25 29 batch25Tabs[29] = true := by decide +kernel
theorem batch25Stage30 : batchTest batch25 30 batch25Tabs[30] = true := by decide +kernel
theorem batch25Stage31 : batchTest batch25 31 batch25Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
