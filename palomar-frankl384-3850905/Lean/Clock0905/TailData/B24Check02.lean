module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage16 : batchTest batch24 16 batch24Tabs[16] = true := by decide +kernel
theorem batch24Stage17 : batchTest batch24 17 batch24Tabs[17] = true := by decide +kernel
theorem batch24Stage18 : batchTest batch24 18 batch24Tabs[18] = true := by decide +kernel
theorem batch24Stage19 : batchTest batch24 19 batch24Tabs[19] = true := by decide +kernel
theorem batch24Stage20 : batchTest batch24 20 batch24Tabs[20] = true := by decide +kernel
theorem batch24Stage21 : batchTest batch24 21 batch24Tabs[21] = true := by decide +kernel
theorem batch24Stage22 : batchTest batch24 22 batch24Tabs[22] = true := by decide +kernel
theorem batch24Stage23 : batchTest batch24 23 batch24Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
