module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage88 : batchTest batch16 88 batch16Tabs[88] = true := by decide +kernel
theorem batch16Stage89 : batchTest batch16 89 batch16Tabs[89] = true := by decide +kernel
theorem batch16Stage90 : batchTest batch16 90 batch16Tabs[90] = true := by decide +kernel
theorem batch16Stage91 : batchTest batch16 91 batch16Tabs[91] = true := by decide +kernel
theorem batch16Stage92 : batchTest batch16 92 batch16Tabs[92] = true := by decide +kernel
theorem batch16Stage93 : batchTest batch16 93 batch16Tabs[93] = true := by decide +kernel
theorem batch16Stage94 : batchTest batch16 94 batch16Tabs[94] = true := by decide +kernel
theorem batch16Stage95 : batchTest batch16 95 batch16Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
