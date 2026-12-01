module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage16 : batchTest batch9 16 batch9Tabs[16] = true := by decide +kernel
theorem batch9Stage17 : batchTest batch9 17 batch9Tabs[17] = true := by decide +kernel
theorem batch9Stage18 : batchTest batch9 18 batch9Tabs[18] = true := by decide +kernel
theorem batch9Stage19 : batchTest batch9 19 batch9Tabs[19] = true := by decide +kernel
theorem batch9Stage20 : batchTest batch9 20 batch9Tabs[20] = true := by decide +kernel
theorem batch9Stage21 : batchTest batch9 21 batch9Tabs[21] = true := by decide +kernel
theorem batch9Stage22 : batchTest batch9 22 batch9Tabs[22] = true := by decide +kernel
theorem batch9Stage23 : batchTest batch9 23 batch9Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
