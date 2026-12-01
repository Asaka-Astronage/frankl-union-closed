module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage72 : batchTest batch25 72 batch25Tabs[72] = true := by decide +kernel
theorem batch25Stage73 : batchTest batch25 73 batch25Tabs[73] = true := by decide +kernel
theorem batch25Stage74 : batchTest batch25 74 batch25Tabs[74] = true := by decide +kernel
theorem batch25Stage75 : batchTest batch25 75 batch25Tabs[75] = true := by decide +kernel
theorem batch25Stage76 : batchTest batch25 76 batch25Tabs[76] = true := by decide +kernel
theorem batch25Stage77 : batchTest batch25 77 batch25Tabs[77] = true := by decide +kernel
theorem batch25Stage78 : batchTest batch25 78 batch25Tabs[78] = true := by decide +kernel
theorem batch25Stage79 : batchTest batch25 79 batch25Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
