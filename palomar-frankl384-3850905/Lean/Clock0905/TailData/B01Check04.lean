module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage32 : batchTest batch1 32 batch1Tabs[32] = true := by decide +kernel
theorem batch1Stage33 : batchTest batch1 33 batch1Tabs[33] = true := by decide +kernel
theorem batch1Stage34 : batchTest batch1 34 batch1Tabs[34] = true := by decide +kernel
theorem batch1Stage35 : batchTest batch1 35 batch1Tabs[35] = true := by decide +kernel
theorem batch1Stage36 : batchTest batch1 36 batch1Tabs[36] = true := by decide +kernel
theorem batch1Stage37 : batchTest batch1 37 batch1Tabs[37] = true := by decide +kernel
theorem batch1Stage38 : batchTest batch1 38 batch1Tabs[38] = true := by decide +kernel
theorem batch1Stage39 : batchTest batch1 39 batch1Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
