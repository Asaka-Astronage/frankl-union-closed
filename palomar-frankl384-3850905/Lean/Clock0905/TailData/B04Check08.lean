module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage64 : batchTest batch4 64 batch4Tabs[64] = true := by decide +kernel
theorem batch4Stage65 : batchTest batch4 65 batch4Tabs[65] = true := by decide +kernel
theorem batch4Stage66 : batchTest batch4 66 batch4Tabs[66] = true := by decide +kernel
theorem batch4Stage67 : batchTest batch4 67 batch4Tabs[67] = true := by decide +kernel
theorem batch4Stage68 : batchTest batch4 68 batch4Tabs[68] = true := by decide +kernel
theorem batch4Stage69 : batchTest batch4 69 batch4Tabs[69] = true := by decide +kernel
theorem batch4Stage70 : batchTest batch4 70 batch4Tabs[70] = true := by decide +kernel
theorem batch4Stage71 : batchTest batch4 71 batch4Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
