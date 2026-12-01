module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage64 : batchTest batch15 64 batch15Tabs[64] = true := by decide +kernel
theorem batch15Stage65 : batchTest batch15 65 batch15Tabs[65] = true := by decide +kernel
theorem batch15Stage66 : batchTest batch15 66 batch15Tabs[66] = true := by decide +kernel
theorem batch15Stage67 : batchTest batch15 67 batch15Tabs[67] = true := by decide +kernel
theorem batch15Stage68 : batchTest batch15 68 batch15Tabs[68] = true := by decide +kernel
theorem batch15Stage69 : batchTest batch15 69 batch15Tabs[69] = true := by decide +kernel
theorem batch15Stage70 : batchTest batch15 70 batch15Tabs[70] = true := by decide +kernel
theorem batch15Stage71 : batchTest batch15 71 batch15Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
