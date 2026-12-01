module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage88 : batchTest batch28 88 batch28Tabs[88] = true := by decide +kernel
theorem batch28Stage89 : batchTest batch28 89 batch28Tabs[89] = true := by decide +kernel
theorem batch28Stage90 : batchTest batch28 90 batch28Tabs[90] = true := by decide +kernel
theorem batch28Stage91 : batchTest batch28 91 batch28Tabs[91] = true := by decide +kernel
theorem batch28Stage92 : batchTest batch28 92 batch28Tabs[92] = true := by decide +kernel
theorem batch28Stage93 : batchTest batch28 93 batch28Tabs[93] = true := by decide +kernel
theorem batch28Stage94 : batchTest batch28 94 batch28Tabs[94] = true := by decide +kernel
theorem batch28Stage95 : batchTest batch28 95 batch28Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
