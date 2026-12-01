module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage32 : batchTest batch17 32 batch17Tabs[32] = true := by decide +kernel
theorem batch17Stage33 : batchTest batch17 33 batch17Tabs[33] = true := by decide +kernel
theorem batch17Stage34 : batchTest batch17 34 batch17Tabs[34] = true := by decide +kernel
theorem batch17Stage35 : batchTest batch17 35 batch17Tabs[35] = true := by decide +kernel
theorem batch17Stage36 : batchTest batch17 36 batch17Tabs[36] = true := by decide +kernel
theorem batch17Stage37 : batchTest batch17 37 batch17Tabs[37] = true := by decide +kernel
theorem batch17Stage38 : batchTest batch17 38 batch17Tabs[38] = true := by decide +kernel
theorem batch17Stage39 : batchTest batch17 39 batch17Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
