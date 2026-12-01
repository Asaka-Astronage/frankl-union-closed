module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage32 : batchTest batch19 32 batch19Tabs[32] = true := by decide +kernel
theorem batch19Stage33 : batchTest batch19 33 batch19Tabs[33] = true := by decide +kernel
theorem batch19Stage34 : batchTest batch19 34 batch19Tabs[34] = true := by decide +kernel
theorem batch19Stage35 : batchTest batch19 35 batch19Tabs[35] = true := by decide +kernel
theorem batch19Stage36 : batchTest batch19 36 batch19Tabs[36] = true := by decide +kernel
theorem batch19Stage37 : batchTest batch19 37 batch19Tabs[37] = true := by decide +kernel
theorem batch19Stage38 : batchTest batch19 38 batch19Tabs[38] = true := by decide +kernel
theorem batch19Stage39 : batchTest batch19 39 batch19Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
