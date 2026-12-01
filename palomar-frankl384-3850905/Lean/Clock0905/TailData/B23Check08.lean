module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage64 : batchTest batch23 64 batch23Tabs[64] = true := by decide +kernel
theorem batch23Stage65 : batchTest batch23 65 batch23Tabs[65] = true := by decide +kernel
theorem batch23Stage66 : batchTest batch23 66 batch23Tabs[66] = true := by decide +kernel
theorem batch23Stage67 : batchTest batch23 67 batch23Tabs[67] = true := by decide +kernel
theorem batch23Stage68 : batchTest batch23 68 batch23Tabs[68] = true := by decide +kernel
theorem batch23Stage69 : batchTest batch23 69 batch23Tabs[69] = true := by decide +kernel
theorem batch23Stage70 : batchTest batch23 70 batch23Tabs[70] = true := by decide +kernel
theorem batch23Stage71 : batchTest batch23 71 batch23Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
