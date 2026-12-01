module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage32 : batchTest batch21 32 batch21Tabs[32] = true := by decide +kernel
theorem batch21Stage33 : batchTest batch21 33 batch21Tabs[33] = true := by decide +kernel
theorem batch21Stage34 : batchTest batch21 34 batch21Tabs[34] = true := by decide +kernel
theorem batch21Stage35 : batchTest batch21 35 batch21Tabs[35] = true := by decide +kernel
theorem batch21Stage36 : batchTest batch21 36 batch21Tabs[36] = true := by decide +kernel
theorem batch21Stage37 : batchTest batch21 37 batch21Tabs[37] = true := by decide +kernel
theorem batch21Stage38 : batchTest batch21 38 batch21Tabs[38] = true := by decide +kernel
theorem batch21Stage39 : batchTest batch21 39 batch21Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
