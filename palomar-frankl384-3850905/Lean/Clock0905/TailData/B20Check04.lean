module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage32 : batchTest batch20 32 batch20Tabs[32] = true := by decide +kernel
theorem batch20Stage33 : batchTest batch20 33 batch20Tabs[33] = true := by decide +kernel
theorem batch20Stage34 : batchTest batch20 34 batch20Tabs[34] = true := by decide +kernel
theorem batch20Stage35 : batchTest batch20 35 batch20Tabs[35] = true := by decide +kernel
theorem batch20Stage36 : batchTest batch20 36 batch20Tabs[36] = true := by decide +kernel
theorem batch20Stage37 : batchTest batch20 37 batch20Tabs[37] = true := by decide +kernel
theorem batch20Stage38 : batchTest batch20 38 batch20Tabs[38] = true := by decide +kernel
theorem batch20Stage39 : batchTest batch20 39 batch20Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
