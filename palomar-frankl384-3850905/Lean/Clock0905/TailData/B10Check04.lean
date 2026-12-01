module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage32 : batchTest batch10 32 batch10Tabs[32] = true := by decide +kernel
theorem batch10Stage33 : batchTest batch10 33 batch10Tabs[33] = true := by decide +kernel
theorem batch10Stage34 : batchTest batch10 34 batch10Tabs[34] = true := by decide +kernel
theorem batch10Stage35 : batchTest batch10 35 batch10Tabs[35] = true := by decide +kernel
theorem batch10Stage36 : batchTest batch10 36 batch10Tabs[36] = true := by decide +kernel
theorem batch10Stage37 : batchTest batch10 37 batch10Tabs[37] = true := by decide +kernel
theorem batch10Stage38 : batchTest batch10 38 batch10Tabs[38] = true := by decide +kernel
theorem batch10Stage39 : batchTest batch10 39 batch10Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
