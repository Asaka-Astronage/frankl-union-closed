module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage64 : batchTest batch18 64 batch18Tabs[64] = true := by decide +kernel
theorem batch18Stage65 : batchTest batch18 65 batch18Tabs[65] = true := by decide +kernel
theorem batch18Stage66 : batchTest batch18 66 batch18Tabs[66] = true := by decide +kernel
theorem batch18Stage67 : batchTest batch18 67 batch18Tabs[67] = true := by decide +kernel
theorem batch18Stage68 : batchTest batch18 68 batch18Tabs[68] = true := by decide +kernel
theorem batch18Stage69 : batchTest batch18 69 batch18Tabs[69] = true := by decide +kernel
theorem batch18Stage70 : batchTest batch18 70 batch18Tabs[70] = true := by decide +kernel
theorem batch18Stage71 : batchTest batch18 71 batch18Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
