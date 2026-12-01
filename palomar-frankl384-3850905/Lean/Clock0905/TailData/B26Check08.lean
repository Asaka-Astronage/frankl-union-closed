module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage64 : batchTest batch26 64 batch26Tabs[64] = true := by decide +kernel
theorem batch26Stage65 : batchTest batch26 65 batch26Tabs[65] = true := by decide +kernel
theorem batch26Stage66 : batchTest batch26 66 batch26Tabs[66] = true := by decide +kernel
theorem batch26Stage67 : batchTest batch26 67 batch26Tabs[67] = true := by decide +kernel
theorem batch26Stage68 : batchTest batch26 68 batch26Tabs[68] = true := by decide +kernel
theorem batch26Stage69 : batchTest batch26 69 batch26Tabs[69] = true := by decide +kernel
theorem batch26Stage70 : batchTest batch26 70 batch26Tabs[70] = true := by decide +kernel
theorem batch26Stage71 : batchTest batch26 71 batch26Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
