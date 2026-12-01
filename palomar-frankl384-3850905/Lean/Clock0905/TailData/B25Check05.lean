module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage40 : batchTest batch25 40 batch25Tabs[40] = true := by decide +kernel
theorem batch25Stage41 : batchTest batch25 41 batch25Tabs[41] = true := by decide +kernel
theorem batch25Stage42 : batchTest batch25 42 batch25Tabs[42] = true := by decide +kernel
theorem batch25Stage43 : batchTest batch25 43 batch25Tabs[43] = true := by decide +kernel
theorem batch25Stage44 : batchTest batch25 44 batch25Tabs[44] = true := by decide +kernel
theorem batch25Stage45 : batchTest batch25 45 batch25Tabs[45] = true := by decide +kernel
theorem batch25Stage46 : batchTest batch25 46 batch25Tabs[46] = true := by decide +kernel
theorem batch25Stage47 : batchTest batch25 47 batch25Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
