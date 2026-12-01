module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage16 : batchTest batch23 16 batch23Tabs[16] = true := by decide +kernel
theorem batch23Stage17 : batchTest batch23 17 batch23Tabs[17] = true := by decide +kernel
theorem batch23Stage18 : batchTest batch23 18 batch23Tabs[18] = true := by decide +kernel
theorem batch23Stage19 : batchTest batch23 19 batch23Tabs[19] = true := by decide +kernel
theorem batch23Stage20 : batchTest batch23 20 batch23Tabs[20] = true := by decide +kernel
theorem batch23Stage21 : batchTest batch23 21 batch23Tabs[21] = true := by decide +kernel
theorem batch23Stage22 : batchTest batch23 22 batch23Tabs[22] = true := by decide +kernel
theorem batch23Stage23 : batchTest batch23 23 batch23Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
