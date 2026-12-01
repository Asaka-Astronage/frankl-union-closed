module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage88 : batchTest batch23 88 batch23Tabs[88] = true := by decide +kernel
theorem batch23Stage89 : batchTest batch23 89 batch23Tabs[89] = true := by decide +kernel
theorem batch23Stage90 : batchTest batch23 90 batch23Tabs[90] = true := by decide +kernel
theorem batch23Stage91 : batchTest batch23 91 batch23Tabs[91] = true := by decide +kernel
theorem batch23Stage92 : batchTest batch23 92 batch23Tabs[92] = true := by decide +kernel
theorem batch23Stage93 : batchTest batch23 93 batch23Tabs[93] = true := by decide +kernel
theorem batch23Stage94 : batchTest batch23 94 batch23Tabs[94] = true := by decide +kernel
theorem batch23Stage95 : batchTest batch23 95 batch23Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
