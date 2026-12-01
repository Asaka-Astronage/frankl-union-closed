module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage32 : batchTest batch9 32 batch9Tabs[32] = true := by decide +kernel
theorem batch9Stage33 : batchTest batch9 33 batch9Tabs[33] = true := by decide +kernel
theorem batch9Stage34 : batchTest batch9 34 batch9Tabs[34] = true := by decide +kernel
theorem batch9Stage35 : batchTest batch9 35 batch9Tabs[35] = true := by decide +kernel
theorem batch9Stage36 : batchTest batch9 36 batch9Tabs[36] = true := by decide +kernel
theorem batch9Stage37 : batchTest batch9 37 batch9Tabs[37] = true := by decide +kernel
theorem batch9Stage38 : batchTest batch9 38 batch9Tabs[38] = true := by decide +kernel
theorem batch9Stage39 : batchTest batch9 39 batch9Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
