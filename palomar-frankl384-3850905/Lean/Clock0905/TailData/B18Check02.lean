module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage16 : batchTest batch18 16 batch18Tabs[16] = true := by decide +kernel
theorem batch18Stage17 : batchTest batch18 17 batch18Tabs[17] = true := by decide +kernel
theorem batch18Stage18 : batchTest batch18 18 batch18Tabs[18] = true := by decide +kernel
theorem batch18Stage19 : batchTest batch18 19 batch18Tabs[19] = true := by decide +kernel
theorem batch18Stage20 : batchTest batch18 20 batch18Tabs[20] = true := by decide +kernel
theorem batch18Stage21 : batchTest batch18 21 batch18Tabs[21] = true := by decide +kernel
theorem batch18Stage22 : batchTest batch18 22 batch18Tabs[22] = true := by decide +kernel
theorem batch18Stage23 : batchTest batch18 23 batch18Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
