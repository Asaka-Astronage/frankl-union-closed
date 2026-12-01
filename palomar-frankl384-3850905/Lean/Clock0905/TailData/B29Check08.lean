module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage64 : batchTest batch29 64 batch29Tabs[64] = true := by decide +kernel
theorem batch29Stage65 : batchTest batch29 65 batch29Tabs[65] = true := by decide +kernel
theorem batch29Stage66 : batchTest batch29 66 batch29Tabs[66] = true := by decide +kernel
theorem batch29Stage67 : batchTest batch29 67 batch29Tabs[67] = true := by decide +kernel
theorem batch29Stage68 : batchTest batch29 68 batch29Tabs[68] = true := by decide +kernel
theorem batch29Stage69 : batchTest batch29 69 batch29Tabs[69] = true := by decide +kernel
theorem batch29Stage70 : batchTest batch29 70 batch29Tabs[70] = true := by decide +kernel
theorem batch29Stage71 : batchTest batch29 71 batch29Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
