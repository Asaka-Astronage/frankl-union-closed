module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage16 : batchTest batch10 16 batch10Tabs[16] = true := by decide +kernel
theorem batch10Stage17 : batchTest batch10 17 batch10Tabs[17] = true := by decide +kernel
theorem batch10Stage18 : batchTest batch10 18 batch10Tabs[18] = true := by decide +kernel
theorem batch10Stage19 : batchTest batch10 19 batch10Tabs[19] = true := by decide +kernel
theorem batch10Stage20 : batchTest batch10 20 batch10Tabs[20] = true := by decide +kernel
theorem batch10Stage21 : batchTest batch10 21 batch10Tabs[21] = true := by decide +kernel
theorem batch10Stage22 : batchTest batch10 22 batch10Tabs[22] = true := by decide +kernel
theorem batch10Stage23 : batchTest batch10 23 batch10Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
