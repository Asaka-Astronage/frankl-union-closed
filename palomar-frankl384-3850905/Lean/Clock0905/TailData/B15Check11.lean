module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage88 : batchTest batch15 88 batch15Tabs[88] = true := by decide +kernel
theorem batch15Stage89 : batchTest batch15 89 batch15Tabs[89] = true := by decide +kernel
theorem batch15Stage90 : batchTest batch15 90 batch15Tabs[90] = true := by decide +kernel
theorem batch15Stage91 : batchTest batch15 91 batch15Tabs[91] = true := by decide +kernel
theorem batch15Stage92 : batchTest batch15 92 batch15Tabs[92] = true := by decide +kernel
theorem batch15Stage93 : batchTest batch15 93 batch15Tabs[93] = true := by decide +kernel
theorem batch15Stage94 : batchTest batch15 94 batch15Tabs[94] = true := by decide +kernel
theorem batch15Stage95 : batchTest batch15 95 batch15Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
