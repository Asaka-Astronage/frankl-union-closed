module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage88 : batchTest batch29 88 batch29Tabs[88] = true := by decide +kernel
theorem batch29Stage89 : batchTest batch29 89 batch29Tabs[89] = true := by decide +kernel
theorem batch29Stage90 : batchTest batch29 90 batch29Tabs[90] = true := by decide +kernel
theorem batch29Stage91 : batchTest batch29 91 batch29Tabs[91] = true := by decide +kernel
theorem batch29Stage92 : batchTest batch29 92 batch29Tabs[92] = true := by decide +kernel
theorem batch29Stage93 : batchTest batch29 93 batch29Tabs[93] = true := by decide +kernel
theorem batch29Stage94 : batchTest batch29 94 batch29Tabs[94] = true := by decide +kernel
theorem batch29Stage95 : batchTest batch29 95 batch29Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
