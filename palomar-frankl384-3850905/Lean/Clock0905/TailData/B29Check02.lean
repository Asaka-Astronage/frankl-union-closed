module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage16 : batchTest batch29 16 batch29Tabs[16] = true := by decide +kernel
theorem batch29Stage17 : batchTest batch29 17 batch29Tabs[17] = true := by decide +kernel
theorem batch29Stage18 : batchTest batch29 18 batch29Tabs[18] = true := by decide +kernel
theorem batch29Stage19 : batchTest batch29 19 batch29Tabs[19] = true := by decide +kernel
theorem batch29Stage20 : batchTest batch29 20 batch29Tabs[20] = true := by decide +kernel
theorem batch29Stage21 : batchTest batch29 21 batch29Tabs[21] = true := by decide +kernel
theorem batch29Stage22 : batchTest batch29 22 batch29Tabs[22] = true := by decide +kernel
theorem batch29Stage23 : batchTest batch29 23 batch29Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
