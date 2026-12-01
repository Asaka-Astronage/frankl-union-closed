module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage16 : batchTest batch8 16 batch8Tabs[16] = true := by decide +kernel
theorem batch8Stage17 : batchTest batch8 17 batch8Tabs[17] = true := by decide +kernel
theorem batch8Stage18 : batchTest batch8 18 batch8Tabs[18] = true := by decide +kernel
theorem batch8Stage19 : batchTest batch8 19 batch8Tabs[19] = true := by decide +kernel
theorem batch8Stage20 : batchTest batch8 20 batch8Tabs[20] = true := by decide +kernel
theorem batch8Stage21 : batchTest batch8 21 batch8Tabs[21] = true := by decide +kernel
theorem batch8Stage22 : batchTest batch8 22 batch8Tabs[22] = true := by decide +kernel
theorem batch8Stage23 : batchTest batch8 23 batch8Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
