module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage64 : batchTest batch24 64 batch24Tabs[64] = true := by decide +kernel
theorem batch24Stage65 : batchTest batch24 65 batch24Tabs[65] = true := by decide +kernel
theorem batch24Stage66 : batchTest batch24 66 batch24Tabs[66] = true := by decide +kernel
theorem batch24Stage67 : batchTest batch24 67 batch24Tabs[67] = true := by decide +kernel
theorem batch24Stage68 : batchTest batch24 68 batch24Tabs[68] = true := by decide +kernel
theorem batch24Stage69 : batchTest batch24 69 batch24Tabs[69] = true := by decide +kernel
theorem batch24Stage70 : batchTest batch24 70 batch24Tabs[70] = true := by decide +kernel
theorem batch24Stage71 : batchTest batch24 71 batch24Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
