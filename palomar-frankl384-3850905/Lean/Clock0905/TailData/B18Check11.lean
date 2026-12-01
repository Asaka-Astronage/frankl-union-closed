module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage88 : batchTest batch18 88 batch18Tabs[88] = true := by decide +kernel
theorem batch18Stage89 : batchTest batch18 89 batch18Tabs[89] = true := by decide +kernel
theorem batch18Stage90 : batchTest batch18 90 batch18Tabs[90] = true := by decide +kernel
theorem batch18Stage91 : batchTest batch18 91 batch18Tabs[91] = true := by decide +kernel
theorem batch18Stage92 : batchTest batch18 92 batch18Tabs[92] = true := by decide +kernel
theorem batch18Stage93 : batchTest batch18 93 batch18Tabs[93] = true := by decide +kernel
theorem batch18Stage94 : batchTest batch18 94 batch18Tabs[94] = true := by decide +kernel
theorem batch18Stage95 : batchTest batch18 95 batch18Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
