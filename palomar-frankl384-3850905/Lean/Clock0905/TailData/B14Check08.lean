module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage64 : batchTest batch14 64 batch14Tabs[64] = true := by decide +kernel
theorem batch14Stage65 : batchTest batch14 65 batch14Tabs[65] = true := by decide +kernel
theorem batch14Stage66 : batchTest batch14 66 batch14Tabs[66] = true := by decide +kernel
theorem batch14Stage67 : batchTest batch14 67 batch14Tabs[67] = true := by decide +kernel
theorem batch14Stage68 : batchTest batch14 68 batch14Tabs[68] = true := by decide +kernel
theorem batch14Stage69 : batchTest batch14 69 batch14Tabs[69] = true := by decide +kernel
theorem batch14Stage70 : batchTest batch14 70 batch14Tabs[70] = true := by decide +kernel
theorem batch14Stage71 : batchTest batch14 71 batch14Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
