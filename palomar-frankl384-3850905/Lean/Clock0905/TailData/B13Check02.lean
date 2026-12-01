module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage16 : batchTest batch13 16 batch13Tabs[16] = true := by decide +kernel
theorem batch13Stage17 : batchTest batch13 17 batch13Tabs[17] = true := by decide +kernel
theorem batch13Stage18 : batchTest batch13 18 batch13Tabs[18] = true := by decide +kernel
theorem batch13Stage19 : batchTest batch13 19 batch13Tabs[19] = true := by decide +kernel
theorem batch13Stage20 : batchTest batch13 20 batch13Tabs[20] = true := by decide +kernel
theorem batch13Stage21 : batchTest batch13 21 batch13Tabs[21] = true := by decide +kernel
theorem batch13Stage22 : batchTest batch13 22 batch13Tabs[22] = true := by decide +kernel
theorem batch13Stage23 : batchTest batch13 23 batch13Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
