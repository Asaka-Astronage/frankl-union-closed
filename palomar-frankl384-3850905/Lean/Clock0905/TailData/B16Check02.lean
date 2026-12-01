module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage16 : batchTest batch16 16 batch16Tabs[16] = true := by decide +kernel
theorem batch16Stage17 : batchTest batch16 17 batch16Tabs[17] = true := by decide +kernel
theorem batch16Stage18 : batchTest batch16 18 batch16Tabs[18] = true := by decide +kernel
theorem batch16Stage19 : batchTest batch16 19 batch16Tabs[19] = true := by decide +kernel
theorem batch16Stage20 : batchTest batch16 20 batch16Tabs[20] = true := by decide +kernel
theorem batch16Stage21 : batchTest batch16 21 batch16Tabs[21] = true := by decide +kernel
theorem batch16Stage22 : batchTest batch16 22 batch16Tabs[22] = true := by decide +kernel
theorem batch16Stage23 : batchTest batch16 23 batch16Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
