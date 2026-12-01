module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage32 : batchTest batch5 32 batch5Tabs[32] = true := by decide +kernel
theorem batch5Stage33 : batchTest batch5 33 batch5Tabs[33] = true := by decide +kernel
theorem batch5Stage34 : batchTest batch5 34 batch5Tabs[34] = true := by decide +kernel
theorem batch5Stage35 : batchTest batch5 35 batch5Tabs[35] = true := by decide +kernel
theorem batch5Stage36 : batchTest batch5 36 batch5Tabs[36] = true := by decide +kernel
theorem batch5Stage37 : batchTest batch5 37 batch5Tabs[37] = true := by decide +kernel
theorem batch5Stage38 : batchTest batch5 38 batch5Tabs[38] = true := by decide +kernel
theorem batch5Stage39 : batchTest batch5 39 batch5Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
