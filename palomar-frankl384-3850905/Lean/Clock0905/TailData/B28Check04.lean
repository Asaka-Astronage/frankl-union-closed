module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage32 : batchTest batch28 32 batch28Tabs[32] = true := by decide +kernel
theorem batch28Stage33 : batchTest batch28 33 batch28Tabs[33] = true := by decide +kernel
theorem batch28Stage34 : batchTest batch28 34 batch28Tabs[34] = true := by decide +kernel
theorem batch28Stage35 : batchTest batch28 35 batch28Tabs[35] = true := by decide +kernel
theorem batch28Stage36 : batchTest batch28 36 batch28Tabs[36] = true := by decide +kernel
theorem batch28Stage37 : batchTest batch28 37 batch28Tabs[37] = true := by decide +kernel
theorem batch28Stage38 : batchTest batch28 38 batch28Tabs[38] = true := by decide +kernel
theorem batch28Stage39 : batchTest batch28 39 batch28Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
