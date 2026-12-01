module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage64 : batchTest batch22 64 batch22Tabs[64] = true := by decide +kernel
theorem batch22Stage65 : batchTest batch22 65 batch22Tabs[65] = true := by decide +kernel
theorem batch22Stage66 : batchTest batch22 66 batch22Tabs[66] = true := by decide +kernel
theorem batch22Stage67 : batchTest batch22 67 batch22Tabs[67] = true := by decide +kernel
theorem batch22Stage68 : batchTest batch22 68 batch22Tabs[68] = true := by decide +kernel
theorem batch22Stage69 : batchTest batch22 69 batch22Tabs[69] = true := by decide +kernel
theorem batch22Stage70 : batchTest batch22 70 batch22Tabs[70] = true := by decide +kernel
theorem batch22Stage71 : batchTest batch22 71 batch22Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
