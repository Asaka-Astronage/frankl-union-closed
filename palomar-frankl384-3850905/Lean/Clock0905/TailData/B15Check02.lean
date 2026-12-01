module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage16 : batchTest batch15 16 batch15Tabs[16] = true := by decide +kernel
theorem batch15Stage17 : batchTest batch15 17 batch15Tabs[17] = true := by decide +kernel
theorem batch15Stage18 : batchTest batch15 18 batch15Tabs[18] = true := by decide +kernel
theorem batch15Stage19 : batchTest batch15 19 batch15Tabs[19] = true := by decide +kernel
theorem batch15Stage20 : batchTest batch15 20 batch15Tabs[20] = true := by decide +kernel
theorem batch15Stage21 : batchTest batch15 21 batch15Tabs[21] = true := by decide +kernel
theorem batch15Stage22 : batchTest batch15 22 batch15Tabs[22] = true := by decide +kernel
theorem batch15Stage23 : batchTest batch15 23 batch15Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
