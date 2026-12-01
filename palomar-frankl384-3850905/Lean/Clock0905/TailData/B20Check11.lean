module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage88 : batchTest batch20 88 batch20Tabs[88] = true := by decide +kernel
theorem batch20Stage89 : batchTest batch20 89 batch20Tabs[89] = true := by decide +kernel
theorem batch20Stage90 : batchTest batch20 90 batch20Tabs[90] = true := by decide +kernel
theorem batch20Stage91 : batchTest batch20 91 batch20Tabs[91] = true := by decide +kernel
theorem batch20Stage92 : batchTest batch20 92 batch20Tabs[92] = true := by decide +kernel
theorem batch20Stage93 : batchTest batch20 93 batch20Tabs[93] = true := by decide +kernel
theorem batch20Stage94 : batchTest batch20 94 batch20Tabs[94] = true := by decide +kernel
theorem batch20Stage95 : batchTest batch20 95 batch20Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
