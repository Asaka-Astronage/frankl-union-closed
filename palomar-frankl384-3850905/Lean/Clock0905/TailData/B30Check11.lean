module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage88 : batchTest batch30 88 batch30Tabs[88] = true := by decide +kernel
theorem batch30Stage89 : batchTest batch30 89 batch30Tabs[89] = true := by decide +kernel
theorem batch30Stage90 : batchTest batch30 90 batch30Tabs[90] = true := by decide +kernel
theorem batch30Stage91 : batchTest batch30 91 batch30Tabs[91] = true := by decide +kernel
theorem batch30Stage92 : batchTest batch30 92 batch30Tabs[92] = true := by decide +kernel
theorem batch30Stage93 : batchTest batch30 93 batch30Tabs[93] = true := by decide +kernel
theorem batch30Stage94 : batchTest batch30 94 batch30Tabs[94] = true := by decide +kernel
theorem batch30Stage95 : batchTest batch30 95 batch30Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
