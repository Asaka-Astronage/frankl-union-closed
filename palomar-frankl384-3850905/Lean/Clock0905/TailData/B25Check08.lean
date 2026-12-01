module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage64 : batchTest batch25 64 batch25Tabs[64] = true := by decide +kernel
theorem batch25Stage65 : batchTest batch25 65 batch25Tabs[65] = true := by decide +kernel
theorem batch25Stage66 : batchTest batch25 66 batch25Tabs[66] = true := by decide +kernel
theorem batch25Stage67 : batchTest batch25 67 batch25Tabs[67] = true := by decide +kernel
theorem batch25Stage68 : batchTest batch25 68 batch25Tabs[68] = true := by decide +kernel
theorem batch25Stage69 : batchTest batch25 69 batch25Tabs[69] = true := by decide +kernel
theorem batch25Stage70 : batchTest batch25 70 batch25Tabs[70] = true := by decide +kernel
theorem batch25Stage71 : batchTest batch25 71 batch25Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
