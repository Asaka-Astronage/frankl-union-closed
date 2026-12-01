module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage32 : batchTest batch6 32 batch6Tabs[32] = true := by decide +kernel
theorem batch6Stage33 : batchTest batch6 33 batch6Tabs[33] = true := by decide +kernel
theorem batch6Stage34 : batchTest batch6 34 batch6Tabs[34] = true := by decide +kernel
theorem batch6Stage35 : batchTest batch6 35 batch6Tabs[35] = true := by decide +kernel
theorem batch6Stage36 : batchTest batch6 36 batch6Tabs[36] = true := by decide +kernel
theorem batch6Stage37 : batchTest batch6 37 batch6Tabs[37] = true := by decide +kernel
theorem batch6Stage38 : batchTest batch6 38 batch6Tabs[38] = true := by decide +kernel
theorem batch6Stage39 : batchTest batch6 39 batch6Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
