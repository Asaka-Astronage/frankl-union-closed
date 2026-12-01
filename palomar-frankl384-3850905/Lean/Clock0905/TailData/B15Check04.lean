module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage32 : batchTest batch15 32 batch15Tabs[32] = true := by decide +kernel
theorem batch15Stage33 : batchTest batch15 33 batch15Tabs[33] = true := by decide +kernel
theorem batch15Stage34 : batchTest batch15 34 batch15Tabs[34] = true := by decide +kernel
theorem batch15Stage35 : batchTest batch15 35 batch15Tabs[35] = true := by decide +kernel
theorem batch15Stage36 : batchTest batch15 36 batch15Tabs[36] = true := by decide +kernel
theorem batch15Stage37 : batchTest batch15 37 batch15Tabs[37] = true := by decide +kernel
theorem batch15Stage38 : batchTest batch15 38 batch15Tabs[38] = true := by decide +kernel
theorem batch15Stage39 : batchTest batch15 39 batch15Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
