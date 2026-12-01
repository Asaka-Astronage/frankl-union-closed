module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage64 : batchTest batch21 64 batch21Tabs[64] = true := by decide +kernel
theorem batch21Stage65 : batchTest batch21 65 batch21Tabs[65] = true := by decide +kernel
theorem batch21Stage66 : batchTest batch21 66 batch21Tabs[66] = true := by decide +kernel
theorem batch21Stage67 : batchTest batch21 67 batch21Tabs[67] = true := by decide +kernel
theorem batch21Stage68 : batchTest batch21 68 batch21Tabs[68] = true := by decide +kernel
theorem batch21Stage69 : batchTest batch21 69 batch21Tabs[69] = true := by decide +kernel
theorem batch21Stage70 : batchTest batch21 70 batch21Tabs[70] = true := by decide +kernel
theorem batch21Stage71 : batchTest batch21 71 batch21Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
