module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage88 : batchTest batch13 88 batch13Tabs[88] = true := by decide +kernel
theorem batch13Stage89 : batchTest batch13 89 batch13Tabs[89] = true := by decide +kernel
theorem batch13Stage90 : batchTest batch13 90 batch13Tabs[90] = true := by decide +kernel
theorem batch13Stage91 : batchTest batch13 91 batch13Tabs[91] = true := by decide +kernel
theorem batch13Stage92 : batchTest batch13 92 batch13Tabs[92] = true := by decide +kernel
theorem batch13Stage93 : batchTest batch13 93 batch13Tabs[93] = true := by decide +kernel
theorem batch13Stage94 : batchTest batch13 94 batch13Tabs[94] = true := by decide +kernel
theorem batch13Stage95 : batchTest batch13 95 batch13Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
