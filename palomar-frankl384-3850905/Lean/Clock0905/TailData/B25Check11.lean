module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage88 : batchTest batch25 88 batch25Tabs[88] = true := by decide +kernel
theorem batch25Stage89 : batchTest batch25 89 batch25Tabs[89] = true := by decide +kernel
theorem batch25Stage90 : batchTest batch25 90 batch25Tabs[90] = true := by decide +kernel
theorem batch25Stage91 : batchTest batch25 91 batch25Tabs[91] = true := by decide +kernel
theorem batch25Stage92 : batchTest batch25 92 batch25Tabs[92] = true := by decide +kernel
theorem batch25Stage93 : batchTest batch25 93 batch25Tabs[93] = true := by decide +kernel
theorem batch25Stage94 : batchTest batch25 94 batch25Tabs[94] = true := by decide +kernel
theorem batch25Stage95 : batchTest batch25 95 batch25Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
