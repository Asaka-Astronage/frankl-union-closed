module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage88 : batchTest batch1 88 batch1Tabs[88] = true := by decide +kernel
theorem batch1Stage89 : batchTest batch1 89 batch1Tabs[89] = true := by decide +kernel
theorem batch1Stage90 : batchTest batch1 90 batch1Tabs[90] = true := by decide +kernel
theorem batch1Stage91 : batchTest batch1 91 batch1Tabs[91] = true := by decide +kernel
theorem batch1Stage92 : batchTest batch1 92 batch1Tabs[92] = true := by decide +kernel
theorem batch1Stage93 : batchTest batch1 93 batch1Tabs[93] = true := by decide +kernel
theorem batch1Stage94 : batchTest batch1 94 batch1Tabs[94] = true := by decide +kernel
theorem batch1Stage95 : batchTest batch1 95 batch1Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
