module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage16 : batchTest batch20 16 batch20Tabs[16] = true := by decide +kernel
theorem batch20Stage17 : batchTest batch20 17 batch20Tabs[17] = true := by decide +kernel
theorem batch20Stage18 : batchTest batch20 18 batch20Tabs[18] = true := by decide +kernel
theorem batch20Stage19 : batchTest batch20 19 batch20Tabs[19] = true := by decide +kernel
theorem batch20Stage20 : batchTest batch20 20 batch20Tabs[20] = true := by decide +kernel
theorem batch20Stage21 : batchTest batch20 21 batch20Tabs[21] = true := by decide +kernel
theorem batch20Stage22 : batchTest batch20 22 batch20Tabs[22] = true := by decide +kernel
theorem batch20Stage23 : batchTest batch20 23 batch20Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
