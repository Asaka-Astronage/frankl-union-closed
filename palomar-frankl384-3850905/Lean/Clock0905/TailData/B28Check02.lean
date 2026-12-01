module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage16 : batchTest batch28 16 batch28Tabs[16] = true := by decide +kernel
theorem batch28Stage17 : batchTest batch28 17 batch28Tabs[17] = true := by decide +kernel
theorem batch28Stage18 : batchTest batch28 18 batch28Tabs[18] = true := by decide +kernel
theorem batch28Stage19 : batchTest batch28 19 batch28Tabs[19] = true := by decide +kernel
theorem batch28Stage20 : batchTest batch28 20 batch28Tabs[20] = true := by decide +kernel
theorem batch28Stage21 : batchTest batch28 21 batch28Tabs[21] = true := by decide +kernel
theorem batch28Stage22 : batchTest batch28 22 batch28Tabs[22] = true := by decide +kernel
theorem batch28Stage23 : batchTest batch28 23 batch28Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
