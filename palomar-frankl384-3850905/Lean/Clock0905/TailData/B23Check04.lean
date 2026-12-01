module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage32 : batchTest batch23 32 batch23Tabs[32] = true := by decide +kernel
theorem batch23Stage33 : batchTest batch23 33 batch23Tabs[33] = true := by decide +kernel
theorem batch23Stage34 : batchTest batch23 34 batch23Tabs[34] = true := by decide +kernel
theorem batch23Stage35 : batchTest batch23 35 batch23Tabs[35] = true := by decide +kernel
theorem batch23Stage36 : batchTest batch23 36 batch23Tabs[36] = true := by decide +kernel
theorem batch23Stage37 : batchTest batch23 37 batch23Tabs[37] = true := by decide +kernel
theorem batch23Stage38 : batchTest batch23 38 batch23Tabs[38] = true := by decide +kernel
theorem batch23Stage39 : batchTest batch23 39 batch23Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
