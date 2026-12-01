module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage32 : batchTest batch16 32 batch16Tabs[32] = true := by decide +kernel
theorem batch16Stage33 : batchTest batch16 33 batch16Tabs[33] = true := by decide +kernel
theorem batch16Stage34 : batchTest batch16 34 batch16Tabs[34] = true := by decide +kernel
theorem batch16Stage35 : batchTest batch16 35 batch16Tabs[35] = true := by decide +kernel
theorem batch16Stage36 : batchTest batch16 36 batch16Tabs[36] = true := by decide +kernel
theorem batch16Stage37 : batchTest batch16 37 batch16Tabs[37] = true := by decide +kernel
theorem batch16Stage38 : batchTest batch16 38 batch16Tabs[38] = true := by decide +kernel
theorem batch16Stage39 : batchTest batch16 39 batch16Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
