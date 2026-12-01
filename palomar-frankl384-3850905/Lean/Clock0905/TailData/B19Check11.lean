module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage88 : batchTest batch19 88 batch19Tabs[88] = true := by decide +kernel
theorem batch19Stage89 : batchTest batch19 89 batch19Tabs[89] = true := by decide +kernel
theorem batch19Stage90 : batchTest batch19 90 batch19Tabs[90] = true := by decide +kernel
theorem batch19Stage91 : batchTest batch19 91 batch19Tabs[91] = true := by decide +kernel
theorem batch19Stage92 : batchTest batch19 92 batch19Tabs[92] = true := by decide +kernel
theorem batch19Stage93 : batchTest batch19 93 batch19Tabs[93] = true := by decide +kernel
theorem batch19Stage94 : batchTest batch19 94 batch19Tabs[94] = true := by decide +kernel
theorem batch19Stage95 : batchTest batch19 95 batch19Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
