module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage16 : batchTest batch27 16 batch27Tabs[16] = true := by decide +kernel
theorem batch27Stage17 : batchTest batch27 17 batch27Tabs[17] = true := by decide +kernel
theorem batch27Stage18 : batchTest batch27 18 batch27Tabs[18] = true := by decide +kernel
theorem batch27Stage19 : batchTest batch27 19 batch27Tabs[19] = true := by decide +kernel
theorem batch27Stage20 : batchTest batch27 20 batch27Tabs[20] = true := by decide +kernel
theorem batch27Stage21 : batchTest batch27 21 batch27Tabs[21] = true := by decide +kernel
theorem batch27Stage22 : batchTest batch27 22 batch27Tabs[22] = true := by decide +kernel
theorem batch27Stage23 : batchTest batch27 23 batch27Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
