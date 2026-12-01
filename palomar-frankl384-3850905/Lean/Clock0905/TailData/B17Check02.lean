module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage16 : batchTest batch17 16 batch17Tabs[16] = true := by decide +kernel
theorem batch17Stage17 : batchTest batch17 17 batch17Tabs[17] = true := by decide +kernel
theorem batch17Stage18 : batchTest batch17 18 batch17Tabs[18] = true := by decide +kernel
theorem batch17Stage19 : batchTest batch17 19 batch17Tabs[19] = true := by decide +kernel
theorem batch17Stage20 : batchTest batch17 20 batch17Tabs[20] = true := by decide +kernel
theorem batch17Stage21 : batchTest batch17 21 batch17Tabs[21] = true := by decide +kernel
theorem batch17Stage22 : batchTest batch17 22 batch17Tabs[22] = true := by decide +kernel
theorem batch17Stage23 : batchTest batch17 23 batch17Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
