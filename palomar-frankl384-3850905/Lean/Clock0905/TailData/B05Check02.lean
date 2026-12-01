module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage16 : batchTest batch5 16 batch5Tabs[16] = true := by decide +kernel
theorem batch5Stage17 : batchTest batch5 17 batch5Tabs[17] = true := by decide +kernel
theorem batch5Stage18 : batchTest batch5 18 batch5Tabs[18] = true := by decide +kernel
theorem batch5Stage19 : batchTest batch5 19 batch5Tabs[19] = true := by decide +kernel
theorem batch5Stage20 : batchTest batch5 20 batch5Tabs[20] = true := by decide +kernel
theorem batch5Stage21 : batchTest batch5 21 batch5Tabs[21] = true := by decide +kernel
theorem batch5Stage22 : batchTest batch5 22 batch5Tabs[22] = true := by decide +kernel
theorem batch5Stage23 : batchTest batch5 23 batch5Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
