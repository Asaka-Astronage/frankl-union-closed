module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage88 : batchTest batch14 88 batch14Tabs[88] = true := by decide +kernel
theorem batch14Stage89 : batchTest batch14 89 batch14Tabs[89] = true := by decide +kernel
theorem batch14Stage90 : batchTest batch14 90 batch14Tabs[90] = true := by decide +kernel
theorem batch14Stage91 : batchTest batch14 91 batch14Tabs[91] = true := by decide +kernel
theorem batch14Stage92 : batchTest batch14 92 batch14Tabs[92] = true := by decide +kernel
theorem batch14Stage93 : batchTest batch14 93 batch14Tabs[93] = true := by decide +kernel
theorem batch14Stage94 : batchTest batch14 94 batch14Tabs[94] = true := by decide +kernel
theorem batch14Stage95 : batchTest batch14 95 batch14Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
