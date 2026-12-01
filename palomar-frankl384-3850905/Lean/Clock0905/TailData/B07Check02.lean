module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage16 : batchTest batch7 16 batch7Tabs[16] = true := by decide +kernel
theorem batch7Stage17 : batchTest batch7 17 batch7Tabs[17] = true := by decide +kernel
theorem batch7Stage18 : batchTest batch7 18 batch7Tabs[18] = true := by decide +kernel
theorem batch7Stage19 : batchTest batch7 19 batch7Tabs[19] = true := by decide +kernel
theorem batch7Stage20 : batchTest batch7 20 batch7Tabs[20] = true := by decide +kernel
theorem batch7Stage21 : batchTest batch7 21 batch7Tabs[21] = true := by decide +kernel
theorem batch7Stage22 : batchTest batch7 22 batch7Tabs[22] = true := by decide +kernel
theorem batch7Stage23 : batchTest batch7 23 batch7Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
