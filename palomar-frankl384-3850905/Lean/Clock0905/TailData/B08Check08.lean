module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage64 : batchTest batch8 64 batch8Tabs[64] = true := by decide +kernel
theorem batch8Stage65 : batchTest batch8 65 batch8Tabs[65] = true := by decide +kernel
theorem batch8Stage66 : batchTest batch8 66 batch8Tabs[66] = true := by decide +kernel
theorem batch8Stage67 : batchTest batch8 67 batch8Tabs[67] = true := by decide +kernel
theorem batch8Stage68 : batchTest batch8 68 batch8Tabs[68] = true := by decide +kernel
theorem batch8Stage69 : batchTest batch8 69 batch8Tabs[69] = true := by decide +kernel
theorem batch8Stage70 : batchTest batch8 70 batch8Tabs[70] = true := by decide +kernel
theorem batch8Stage71 : batchTest batch8 71 batch8Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
