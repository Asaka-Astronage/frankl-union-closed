module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage16 : batchTest batch14 16 batch14Tabs[16] = true := by decide +kernel
theorem batch14Stage17 : batchTest batch14 17 batch14Tabs[17] = true := by decide +kernel
theorem batch14Stage18 : batchTest batch14 18 batch14Tabs[18] = true := by decide +kernel
theorem batch14Stage19 : batchTest batch14 19 batch14Tabs[19] = true := by decide +kernel
theorem batch14Stage20 : batchTest batch14 20 batch14Tabs[20] = true := by decide +kernel
theorem batch14Stage21 : batchTest batch14 21 batch14Tabs[21] = true := by decide +kernel
theorem batch14Stage22 : batchTest batch14 22 batch14Tabs[22] = true := by decide +kernel
theorem batch14Stage23 : batchTest batch14 23 batch14Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
