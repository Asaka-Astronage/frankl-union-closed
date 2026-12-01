module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage64 : batchTest batch6 64 batch6Tabs[64] = true := by decide +kernel
theorem batch6Stage65 : batchTest batch6 65 batch6Tabs[65] = true := by decide +kernel
theorem batch6Stage66 : batchTest batch6 66 batch6Tabs[66] = true := by decide +kernel
theorem batch6Stage67 : batchTest batch6 67 batch6Tabs[67] = true := by decide +kernel
theorem batch6Stage68 : batchTest batch6 68 batch6Tabs[68] = true := by decide +kernel
theorem batch6Stage69 : batchTest batch6 69 batch6Tabs[69] = true := by decide +kernel
theorem batch6Stage70 : batchTest batch6 70 batch6Tabs[70] = true := by decide +kernel
theorem batch6Stage71 : batchTest batch6 71 batch6Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
