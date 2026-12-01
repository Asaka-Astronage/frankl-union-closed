module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage64 : batchTest batch20 64 batch20Tabs[64] = true := by decide +kernel
theorem batch20Stage65 : batchTest batch20 65 batch20Tabs[65] = true := by decide +kernel
theorem batch20Stage66 : batchTest batch20 66 batch20Tabs[66] = true := by decide +kernel
theorem batch20Stage67 : batchTest batch20 67 batch20Tabs[67] = true := by decide +kernel
theorem batch20Stage68 : batchTest batch20 68 batch20Tabs[68] = true := by decide +kernel
theorem batch20Stage69 : batchTest batch20 69 batch20Tabs[69] = true := by decide +kernel
theorem batch20Stage70 : batchTest batch20 70 batch20Tabs[70] = true := by decide +kernel
theorem batch20Stage71 : batchTest batch20 71 batch20Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
