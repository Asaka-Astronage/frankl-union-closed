module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage32 : batchTest batch7 32 batch7Tabs[32] = true := by decide +kernel
theorem batch7Stage33 : batchTest batch7 33 batch7Tabs[33] = true := by decide +kernel
theorem batch7Stage34 : batchTest batch7 34 batch7Tabs[34] = true := by decide +kernel
theorem batch7Stage35 : batchTest batch7 35 batch7Tabs[35] = true := by decide +kernel
theorem batch7Stage36 : batchTest batch7 36 batch7Tabs[36] = true := by decide +kernel
theorem batch7Stage37 : batchTest batch7 37 batch7Tabs[37] = true := by decide +kernel
theorem batch7Stage38 : batchTest batch7 38 batch7Tabs[38] = true := by decide +kernel
theorem batch7Stage39 : batchTest batch7 39 batch7Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
