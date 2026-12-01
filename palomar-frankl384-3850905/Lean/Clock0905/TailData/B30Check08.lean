module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage64 : batchTest batch30 64 batch30Tabs[64] = true := by decide +kernel
theorem batch30Stage65 : batchTest batch30 65 batch30Tabs[65] = true := by decide +kernel
theorem batch30Stage66 : batchTest batch30 66 batch30Tabs[66] = true := by decide +kernel
theorem batch30Stage67 : batchTest batch30 67 batch30Tabs[67] = true := by decide +kernel
theorem batch30Stage68 : batchTest batch30 68 batch30Tabs[68] = true := by decide +kernel
theorem batch30Stage69 : batchTest batch30 69 batch30Tabs[69] = true := by decide +kernel
theorem batch30Stage70 : batchTest batch30 70 batch30Tabs[70] = true := by decide +kernel
theorem batch30Stage71 : batchTest batch30 71 batch30Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
