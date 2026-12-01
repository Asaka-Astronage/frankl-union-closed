module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage16 : batchTest batch26 16 batch26Tabs[16] = true := by decide +kernel
theorem batch26Stage17 : batchTest batch26 17 batch26Tabs[17] = true := by decide +kernel
theorem batch26Stage18 : batchTest batch26 18 batch26Tabs[18] = true := by decide +kernel
theorem batch26Stage19 : batchTest batch26 19 batch26Tabs[19] = true := by decide +kernel
theorem batch26Stage20 : batchTest batch26 20 batch26Tabs[20] = true := by decide +kernel
theorem batch26Stage21 : batchTest batch26 21 batch26Tabs[21] = true := by decide +kernel
theorem batch26Stage22 : batchTest batch26 22 batch26Tabs[22] = true := by decide +kernel
theorem batch26Stage23 : batchTest batch26 23 batch26Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
