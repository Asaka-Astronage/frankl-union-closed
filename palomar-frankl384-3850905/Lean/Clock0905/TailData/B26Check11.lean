module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage88 : batchTest batch26 88 batch26Tabs[88] = true := by decide +kernel
theorem batch26Stage89 : batchTest batch26 89 batch26Tabs[89] = true := by decide +kernel
theorem batch26Stage90 : batchTest batch26 90 batch26Tabs[90] = true := by decide +kernel
theorem batch26Stage91 : batchTest batch26 91 batch26Tabs[91] = true := by decide +kernel
theorem batch26Stage92 : batchTest batch26 92 batch26Tabs[92] = true := by decide +kernel
theorem batch26Stage93 : batchTest batch26 93 batch26Tabs[93] = true := by decide +kernel
theorem batch26Stage94 : batchTest batch26 94 batch26Tabs[94] = true := by decide +kernel
theorem batch26Stage95 : batchTest batch26 95 batch26Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
