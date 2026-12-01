module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage88 : batchTest batch8 88 batch8Tabs[88] = true := by decide +kernel
theorem batch8Stage89 : batchTest batch8 89 batch8Tabs[89] = true := by decide +kernel
theorem batch8Stage90 : batchTest batch8 90 batch8Tabs[90] = true := by decide +kernel
theorem batch8Stage91 : batchTest batch8 91 batch8Tabs[91] = true := by decide +kernel
theorem batch8Stage92 : batchTest batch8 92 batch8Tabs[92] = true := by decide +kernel
theorem batch8Stage93 : batchTest batch8 93 batch8Tabs[93] = true := by decide +kernel
theorem batch8Stage94 : batchTest batch8 94 batch8Tabs[94] = true := by decide +kernel
theorem batch8Stage95 : batchTest batch8 95 batch8Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
