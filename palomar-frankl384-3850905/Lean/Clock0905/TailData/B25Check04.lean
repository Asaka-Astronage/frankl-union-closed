module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage32 : batchTest batch25 32 batch25Tabs[32] = true := by decide +kernel
theorem batch25Stage33 : batchTest batch25 33 batch25Tabs[33] = true := by decide +kernel
theorem batch25Stage34 : batchTest batch25 34 batch25Tabs[34] = true := by decide +kernel
theorem batch25Stage35 : batchTest batch25 35 batch25Tabs[35] = true := by decide +kernel
theorem batch25Stage36 : batchTest batch25 36 batch25Tabs[36] = true := by decide +kernel
theorem batch25Stage37 : batchTest batch25 37 batch25Tabs[37] = true := by decide +kernel
theorem batch25Stage38 : batchTest batch25 38 batch25Tabs[38] = true := by decide +kernel
theorem batch25Stage39 : batchTest batch25 39 batch25Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
