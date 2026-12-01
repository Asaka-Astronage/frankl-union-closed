module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage88 : batchTest batch10 88 batch10Tabs[88] = true := by decide +kernel
theorem batch10Stage89 : batchTest batch10 89 batch10Tabs[89] = true := by decide +kernel
theorem batch10Stage90 : batchTest batch10 90 batch10Tabs[90] = true := by decide +kernel
theorem batch10Stage91 : batchTest batch10 91 batch10Tabs[91] = true := by decide +kernel
theorem batch10Stage92 : batchTest batch10 92 batch10Tabs[92] = true := by decide +kernel
theorem batch10Stage93 : batchTest batch10 93 batch10Tabs[93] = true := by decide +kernel
theorem batch10Stage94 : batchTest batch10 94 batch10Tabs[94] = true := by decide +kernel
theorem batch10Stage95 : batchTest batch10 95 batch10Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
