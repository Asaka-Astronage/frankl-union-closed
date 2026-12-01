module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage32 : batchTest batch14 32 batch14Tabs[32] = true := by decide +kernel
theorem batch14Stage33 : batchTest batch14 33 batch14Tabs[33] = true := by decide +kernel
theorem batch14Stage34 : batchTest batch14 34 batch14Tabs[34] = true := by decide +kernel
theorem batch14Stage35 : batchTest batch14 35 batch14Tabs[35] = true := by decide +kernel
theorem batch14Stage36 : batchTest batch14 36 batch14Tabs[36] = true := by decide +kernel
theorem batch14Stage37 : batchTest batch14 37 batch14Tabs[37] = true := by decide +kernel
theorem batch14Stage38 : batchTest batch14 38 batch14Tabs[38] = true := by decide +kernel
theorem batch14Stage39 : batchTest batch14 39 batch14Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
