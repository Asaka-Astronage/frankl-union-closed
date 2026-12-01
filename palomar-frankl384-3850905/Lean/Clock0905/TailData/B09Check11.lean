module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage88 : batchTest batch9 88 batch9Tabs[88] = true := by decide +kernel
theorem batch9Stage89 : batchTest batch9 89 batch9Tabs[89] = true := by decide +kernel
theorem batch9Stage90 : batchTest batch9 90 batch9Tabs[90] = true := by decide +kernel
theorem batch9Stage91 : batchTest batch9 91 batch9Tabs[91] = true := by decide +kernel
theorem batch9Stage92 : batchTest batch9 92 batch9Tabs[92] = true := by decide +kernel
theorem batch9Stage93 : batchTest batch9 93 batch9Tabs[93] = true := by decide +kernel
theorem batch9Stage94 : batchTest batch9 94 batch9Tabs[94] = true := by decide +kernel
theorem batch9Stage95 : batchTest batch9 95 batch9Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
