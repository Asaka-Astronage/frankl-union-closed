module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage0 : batchTest batch25 0 batch25Tabs[0] = true := by decide +kernel
theorem batch25Stage1 : batchTest batch25 1 batch25Tabs[1] = true := by decide +kernel
theorem batch25Stage2 : batchTest batch25 2 batch25Tabs[2] = true := by decide +kernel
theorem batch25Stage3 : batchTest batch25 3 batch25Tabs[3] = true := by decide +kernel
theorem batch25Stage4 : batchTest batch25 4 batch25Tabs[4] = true := by decide +kernel
theorem batch25Stage5 : batchTest batch25 5 batch25Tabs[5] = true := by decide +kernel
theorem batch25Stage6 : batchTest batch25 6 batch25Tabs[6] = true := by decide +kernel
theorem batch25Stage7 : batchTest batch25 7 batch25Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
