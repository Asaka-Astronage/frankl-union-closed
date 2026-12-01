module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage64 : batchTest batch9 64 batch9Tabs[64] = true := by decide +kernel
theorem batch9Stage65 : batchTest batch9 65 batch9Tabs[65] = true := by decide +kernel
theorem batch9Stage66 : batchTest batch9 66 batch9Tabs[66] = true := by decide +kernel
theorem batch9Stage67 : batchTest batch9 67 batch9Tabs[67] = true := by decide +kernel
theorem batch9Stage68 : batchTest batch9 68 batch9Tabs[68] = true := by decide +kernel
theorem batch9Stage69 : batchTest batch9 69 batch9Tabs[69] = true := by decide +kernel
theorem batch9Stage70 : batchTest batch9 70 batch9Tabs[70] = true := by decide +kernel
theorem batch9Stage71 : batchTest batch9 71 batch9Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
