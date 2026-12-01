module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage16 : batchTest batch6 16 batch6Tabs[16] = true := by decide +kernel
theorem batch6Stage17 : batchTest batch6 17 batch6Tabs[17] = true := by decide +kernel
theorem batch6Stage18 : batchTest batch6 18 batch6Tabs[18] = true := by decide +kernel
theorem batch6Stage19 : batchTest batch6 19 batch6Tabs[19] = true := by decide +kernel
theorem batch6Stage20 : batchTest batch6 20 batch6Tabs[20] = true := by decide +kernel
theorem batch6Stage21 : batchTest batch6 21 batch6Tabs[21] = true := by decide +kernel
theorem batch6Stage22 : batchTest batch6 22 batch6Tabs[22] = true := by decide +kernel
theorem batch6Stage23 : batchTest batch6 23 batch6Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
