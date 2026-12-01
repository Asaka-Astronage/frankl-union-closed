module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage64 : batchTest batch19 64 batch19Tabs[64] = true := by decide +kernel
theorem batch19Stage65 : batchTest batch19 65 batch19Tabs[65] = true := by decide +kernel
theorem batch19Stage66 : batchTest batch19 66 batch19Tabs[66] = true := by decide +kernel
theorem batch19Stage67 : batchTest batch19 67 batch19Tabs[67] = true := by decide +kernel
theorem batch19Stage68 : batchTest batch19 68 batch19Tabs[68] = true := by decide +kernel
theorem batch19Stage69 : batchTest batch19 69 batch19Tabs[69] = true := by decide +kernel
theorem batch19Stage70 : batchTest batch19 70 batch19Tabs[70] = true := by decide +kernel
theorem batch19Stage71 : batchTest batch19 71 batch19Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
