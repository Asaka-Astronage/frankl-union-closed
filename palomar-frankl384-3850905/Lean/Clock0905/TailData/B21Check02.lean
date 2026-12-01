module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage16 : batchTest batch21 16 batch21Tabs[16] = true := by decide +kernel
theorem batch21Stage17 : batchTest batch21 17 batch21Tabs[17] = true := by decide +kernel
theorem batch21Stage18 : batchTest batch21 18 batch21Tabs[18] = true := by decide +kernel
theorem batch21Stage19 : batchTest batch21 19 batch21Tabs[19] = true := by decide +kernel
theorem batch21Stage20 : batchTest batch21 20 batch21Tabs[20] = true := by decide +kernel
theorem batch21Stage21 : batchTest batch21 21 batch21Tabs[21] = true := by decide +kernel
theorem batch21Stage22 : batchTest batch21 22 batch21Tabs[22] = true := by decide +kernel
theorem batch21Stage23 : batchTest batch21 23 batch21Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
