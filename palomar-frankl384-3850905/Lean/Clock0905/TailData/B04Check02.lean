module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage16 : batchTest batch4 16 batch4Tabs[16] = true := by decide +kernel
theorem batch4Stage17 : batchTest batch4 17 batch4Tabs[17] = true := by decide +kernel
theorem batch4Stage18 : batchTest batch4 18 batch4Tabs[18] = true := by decide +kernel
theorem batch4Stage19 : batchTest batch4 19 batch4Tabs[19] = true := by decide +kernel
theorem batch4Stage20 : batchTest batch4 20 batch4Tabs[20] = true := by decide +kernel
theorem batch4Stage21 : batchTest batch4 21 batch4Tabs[21] = true := by decide +kernel
theorem batch4Stage22 : batchTest batch4 22 batch4Tabs[22] = true := by decide +kernel
theorem batch4Stage23 : batchTest batch4 23 batch4Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
