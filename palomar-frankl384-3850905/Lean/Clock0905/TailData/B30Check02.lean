module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage16 : batchTest batch30 16 batch30Tabs[16] = true := by decide +kernel
theorem batch30Stage17 : batchTest batch30 17 batch30Tabs[17] = true := by decide +kernel
theorem batch30Stage18 : batchTest batch30 18 batch30Tabs[18] = true := by decide +kernel
theorem batch30Stage19 : batchTest batch30 19 batch30Tabs[19] = true := by decide +kernel
theorem batch30Stage20 : batchTest batch30 20 batch30Tabs[20] = true := by decide +kernel
theorem batch30Stage21 : batchTest batch30 21 batch30Tabs[21] = true := by decide +kernel
theorem batch30Stage22 : batchTest batch30 22 batch30Tabs[22] = true := by decide +kernel
theorem batch30Stage23 : batchTest batch30 23 batch30Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
