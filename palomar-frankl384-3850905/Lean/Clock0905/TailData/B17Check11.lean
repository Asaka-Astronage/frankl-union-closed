module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage88 : batchTest batch17 88 batch17Tabs[88] = true := by decide +kernel
theorem batch17Stage89 : batchTest batch17 89 batch17Tabs[89] = true := by decide +kernel
theorem batch17Stage90 : batchTest batch17 90 batch17Tabs[90] = true := by decide +kernel
theorem batch17Stage91 : batchTest batch17 91 batch17Tabs[91] = true := by decide +kernel
theorem batch17Stage92 : batchTest batch17 92 batch17Tabs[92] = true := by decide +kernel
theorem batch17Stage93 : batchTest batch17 93 batch17Tabs[93] = true := by decide +kernel
theorem batch17Stage94 : batchTest batch17 94 batch17Tabs[94] = true := by decide +kernel
theorem batch17Stage95 : batchTest batch17 95 batch17Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
