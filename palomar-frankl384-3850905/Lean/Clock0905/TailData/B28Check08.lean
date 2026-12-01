module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage64 : batchTest batch28 64 batch28Tabs[64] = true := by decide +kernel
theorem batch28Stage65 : batchTest batch28 65 batch28Tabs[65] = true := by decide +kernel
theorem batch28Stage66 : batchTest batch28 66 batch28Tabs[66] = true := by decide +kernel
theorem batch28Stage67 : batchTest batch28 67 batch28Tabs[67] = true := by decide +kernel
theorem batch28Stage68 : batchTest batch28 68 batch28Tabs[68] = true := by decide +kernel
theorem batch28Stage69 : batchTest batch28 69 batch28Tabs[69] = true := by decide +kernel
theorem batch28Stage70 : batchTest batch28 70 batch28Tabs[70] = true := by decide +kernel
theorem batch28Stage71 : batchTest batch28 71 batch28Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
