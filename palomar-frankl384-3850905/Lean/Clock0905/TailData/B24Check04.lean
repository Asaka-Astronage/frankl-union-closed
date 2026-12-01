module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage32 : batchTest batch24 32 batch24Tabs[32] = true := by decide +kernel
theorem batch24Stage33 : batchTest batch24 33 batch24Tabs[33] = true := by decide +kernel
theorem batch24Stage34 : batchTest batch24 34 batch24Tabs[34] = true := by decide +kernel
theorem batch24Stage35 : batchTest batch24 35 batch24Tabs[35] = true := by decide +kernel
theorem batch24Stage36 : batchTest batch24 36 batch24Tabs[36] = true := by decide +kernel
theorem batch24Stage37 : batchTest batch24 37 batch24Tabs[37] = true := by decide +kernel
theorem batch24Stage38 : batchTest batch24 38 batch24Tabs[38] = true := by decide +kernel
theorem batch24Stage39 : batchTest batch24 39 batch24Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
