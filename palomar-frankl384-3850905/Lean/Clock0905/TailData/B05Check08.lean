module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage64 : batchTest batch5 64 batch5Tabs[64] = true := by decide +kernel
theorem batch5Stage65 : batchTest batch5 65 batch5Tabs[65] = true := by decide +kernel
theorem batch5Stage66 : batchTest batch5 66 batch5Tabs[66] = true := by decide +kernel
theorem batch5Stage67 : batchTest batch5 67 batch5Tabs[67] = true := by decide +kernel
theorem batch5Stage68 : batchTest batch5 68 batch5Tabs[68] = true := by decide +kernel
theorem batch5Stage69 : batchTest batch5 69 batch5Tabs[69] = true := by decide +kernel
theorem batch5Stage70 : batchTest batch5 70 batch5Tabs[70] = true := by decide +kernel
theorem batch5Stage71 : batchTest batch5 71 batch5Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
