module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage32 : batchTest batch26 32 batch26Tabs[32] = true := by decide +kernel
theorem batch26Stage33 : batchTest batch26 33 batch26Tabs[33] = true := by decide +kernel
theorem batch26Stage34 : batchTest batch26 34 batch26Tabs[34] = true := by decide +kernel
theorem batch26Stage35 : batchTest batch26 35 batch26Tabs[35] = true := by decide +kernel
theorem batch26Stage36 : batchTest batch26 36 batch26Tabs[36] = true := by decide +kernel
theorem batch26Stage37 : batchTest batch26 37 batch26Tabs[37] = true := by decide +kernel
theorem batch26Stage38 : batchTest batch26 38 batch26Tabs[38] = true := by decide +kernel
theorem batch26Stage39 : batchTest batch26 39 batch26Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
