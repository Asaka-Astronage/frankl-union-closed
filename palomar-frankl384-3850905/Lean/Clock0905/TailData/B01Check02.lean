module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage16 : batchTest batch1 16 batch1Tabs[16] = true := by decide +kernel
theorem batch1Stage17 : batchTest batch1 17 batch1Tabs[17] = true := by decide +kernel
theorem batch1Stage18 : batchTest batch1 18 batch1Tabs[18] = true := by decide +kernel
theorem batch1Stage19 : batchTest batch1 19 batch1Tabs[19] = true := by decide +kernel
theorem batch1Stage20 : batchTest batch1 20 batch1Tabs[20] = true := by decide +kernel
theorem batch1Stage21 : batchTest batch1 21 batch1Tabs[21] = true := by decide +kernel
theorem batch1Stage22 : batchTest batch1 22 batch1Tabs[22] = true := by decide +kernel
theorem batch1Stage23 : batchTest batch1 23 batch1Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
