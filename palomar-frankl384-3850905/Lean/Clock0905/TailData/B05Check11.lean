module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage88 : batchTest batch5 88 batch5Tabs[88] = true := by decide +kernel
theorem batch5Stage89 : batchTest batch5 89 batch5Tabs[89] = true := by decide +kernel
theorem batch5Stage90 : batchTest batch5 90 batch5Tabs[90] = true := by decide +kernel
theorem batch5Stage91 : batchTest batch5 91 batch5Tabs[91] = true := by decide +kernel
theorem batch5Stage92 : batchTest batch5 92 batch5Tabs[92] = true := by decide +kernel
theorem batch5Stage93 : batchTest batch5 93 batch5Tabs[93] = true := by decide +kernel
theorem batch5Stage94 : batchTest batch5 94 batch5Tabs[94] = true := by decide +kernel
theorem batch5Stage95 : batchTest batch5 95 batch5Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
