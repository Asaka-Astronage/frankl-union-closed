module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage88 : batchTest batch3 88 batch3Tabs[88] = true := by decide +kernel
theorem batch3Stage89 : batchTest batch3 89 batch3Tabs[89] = true := by decide +kernel
theorem batch3Stage90 : batchTest batch3 90 batch3Tabs[90] = true := by decide +kernel
theorem batch3Stage91 : batchTest batch3 91 batch3Tabs[91] = true := by decide +kernel
theorem batch3Stage92 : batchTest batch3 92 batch3Tabs[92] = true := by decide +kernel
theorem batch3Stage93 : batchTest batch3 93 batch3Tabs[93] = true := by decide +kernel
theorem batch3Stage94 : batchTest batch3 94 batch3Tabs[94] = true := by decide +kernel
theorem batch3Stage95 : batchTest batch3 95 batch3Tabs[95] = true := by decide +kernel

end Frankl.Clock0905.Data
