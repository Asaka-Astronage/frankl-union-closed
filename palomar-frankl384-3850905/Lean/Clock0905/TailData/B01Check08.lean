module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage64 : batchTest batch1 64 batch1Tabs[64] = true := by decide +kernel
theorem batch1Stage65 : batchTest batch1 65 batch1Tabs[65] = true := by decide +kernel
theorem batch1Stage66 : batchTest batch1 66 batch1Tabs[66] = true := by decide +kernel
theorem batch1Stage67 : batchTest batch1 67 batch1Tabs[67] = true := by decide +kernel
theorem batch1Stage68 : batchTest batch1 68 batch1Tabs[68] = true := by decide +kernel
theorem batch1Stage69 : batchTest batch1 69 batch1Tabs[69] = true := by decide +kernel
theorem batch1Stage70 : batchTest batch1 70 batch1Tabs[70] = true := by decide +kernel
theorem batch1Stage71 : batchTest batch1 71 batch1Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
