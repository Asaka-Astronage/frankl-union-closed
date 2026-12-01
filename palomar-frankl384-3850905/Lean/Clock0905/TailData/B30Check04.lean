module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage32 : batchTest batch30 32 batch30Tabs[32] = true := by decide +kernel
theorem batch30Stage33 : batchTest batch30 33 batch30Tabs[33] = true := by decide +kernel
theorem batch30Stage34 : batchTest batch30 34 batch30Tabs[34] = true := by decide +kernel
theorem batch30Stage35 : batchTest batch30 35 batch30Tabs[35] = true := by decide +kernel
theorem batch30Stage36 : batchTest batch30 36 batch30Tabs[36] = true := by decide +kernel
theorem batch30Stage37 : batchTest batch30 37 batch30Tabs[37] = true := by decide +kernel
theorem batch30Stage38 : batchTest batch30 38 batch30Tabs[38] = true := by decide +kernel
theorem batch30Stage39 : batchTest batch30 39 batch30Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
