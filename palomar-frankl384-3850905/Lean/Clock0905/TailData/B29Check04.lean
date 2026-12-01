module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage32 : batchTest batch29 32 batch29Tabs[32] = true := by decide +kernel
theorem batch29Stage33 : batchTest batch29 33 batch29Tabs[33] = true := by decide +kernel
theorem batch29Stage34 : batchTest batch29 34 batch29Tabs[34] = true := by decide +kernel
theorem batch29Stage35 : batchTest batch29 35 batch29Tabs[35] = true := by decide +kernel
theorem batch29Stage36 : batchTest batch29 36 batch29Tabs[36] = true := by decide +kernel
theorem batch29Stage37 : batchTest batch29 37 batch29Tabs[37] = true := by decide +kernel
theorem batch29Stage38 : batchTest batch29 38 batch29Tabs[38] = true := by decide +kernel
theorem batch29Stage39 : batchTest batch29 39 batch29Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
