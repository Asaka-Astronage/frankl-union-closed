module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage32 : batchTest batch4 32 batch4Tabs[32] = true := by decide +kernel
theorem batch4Stage33 : batchTest batch4 33 batch4Tabs[33] = true := by decide +kernel
theorem batch4Stage34 : batchTest batch4 34 batch4Tabs[34] = true := by decide +kernel
theorem batch4Stage35 : batchTest batch4 35 batch4Tabs[35] = true := by decide +kernel
theorem batch4Stage36 : batchTest batch4 36 batch4Tabs[36] = true := by decide +kernel
theorem batch4Stage37 : batchTest batch4 37 batch4Tabs[37] = true := by decide +kernel
theorem batch4Stage38 : batchTest batch4 38 batch4Tabs[38] = true := by decide +kernel
theorem batch4Stage39 : batchTest batch4 39 batch4Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
