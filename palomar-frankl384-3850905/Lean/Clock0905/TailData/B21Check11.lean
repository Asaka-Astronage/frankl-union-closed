module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage88 : batchTest batch21 88 batch21Tabs[88] = true := by decide +kernel
theorem batch21Stage89 : batchTest batch21 89 batch21Tabs[89] = true := by decide +kernel
theorem batch21Stage90 : batchTest batch21 90 batch21Tabs[90] = true := by decide +kernel
theorem batch21Stage91 : batchTest batch21 91 batch21Tabs[91] = true := by decide +kernel
theorem batch21Stage92 : batchTest batch21 92 batch21Tabs[92] = true := by decide +kernel
theorem batch21Stage93 : batchTest batch21 93 batch21Tabs[93] = true := by decide +kernel
theorem batch21Stage94 : batchTest batch21 94 batch21Tabs[94] = true := by decide +kernel
theorem batch21Stage95 : batchTest batch21 95 batch21Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
