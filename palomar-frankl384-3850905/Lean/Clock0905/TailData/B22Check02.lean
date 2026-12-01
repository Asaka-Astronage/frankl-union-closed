module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage16 : batchTest batch22 16 batch22Tabs[16] = true := by decide +kernel
theorem batch22Stage17 : batchTest batch22 17 batch22Tabs[17] = true := by decide +kernel
theorem batch22Stage18 : batchTest batch22 18 batch22Tabs[18] = true := by decide +kernel
theorem batch22Stage19 : batchTest batch22 19 batch22Tabs[19] = true := by decide +kernel
theorem batch22Stage20 : batchTest batch22 20 batch22Tabs[20] = true := by decide +kernel
theorem batch22Stage21 : batchTest batch22 21 batch22Tabs[21] = true := by decide +kernel
theorem batch22Stage22 : batchTest batch22 22 batch22Tabs[22] = true := by decide +kernel
theorem batch22Stage23 : batchTest batch22 23 batch22Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
