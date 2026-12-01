module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage88 : batchTest batch24 88 batch24Tabs[88] = true := by decide +kernel
theorem batch24Stage89 : batchTest batch24 89 batch24Tabs[89] = true := by decide +kernel
theorem batch24Stage90 : batchTest batch24 90 batch24Tabs[90] = true := by decide +kernel
theorem batch24Stage91 : batchTest batch24 91 batch24Tabs[91] = true := by decide +kernel
theorem batch24Stage92 : batchTest batch24 92 batch24Tabs[92] = true := by decide +kernel
theorem batch24Stage93 : batchTest batch24 93 batch24Tabs[93] = true := by decide +kernel
theorem batch24Stage94 : batchTest batch24 94 batch24Tabs[94] = true := by decide +kernel
theorem batch24Stage95 : batchTest batch24 95 batch24Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
