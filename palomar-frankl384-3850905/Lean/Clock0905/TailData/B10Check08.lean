module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage64 : batchTest batch10 64 batch10Tabs[64] = true := by decide +kernel
theorem batch10Stage65 : batchTest batch10 65 batch10Tabs[65] = true := by decide +kernel
theorem batch10Stage66 : batchTest batch10 66 batch10Tabs[66] = true := by decide +kernel
theorem batch10Stage67 : batchTest batch10 67 batch10Tabs[67] = true := by decide +kernel
theorem batch10Stage68 : batchTest batch10 68 batch10Tabs[68] = true := by decide +kernel
theorem batch10Stage69 : batchTest batch10 69 batch10Tabs[69] = true := by decide +kernel
theorem batch10Stage70 : batchTest batch10 70 batch10Tabs[70] = true := by decide +kernel
theorem batch10Stage71 : batchTest batch10 71 batch10Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
