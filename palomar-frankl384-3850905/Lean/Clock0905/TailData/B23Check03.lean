module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage24 : batchTest batch23 24 batch23Tabs[24] = true := by decide +kernel
theorem batch23Stage25 : batchTest batch23 25 batch23Tabs[25] = true := by decide +kernel
theorem batch23Stage26 : batchTest batch23 26 batch23Tabs[26] = true := by decide +kernel
theorem batch23Stage27 : batchTest batch23 27 batch23Tabs[27] = true := by decide +kernel
theorem batch23Stage28 : batchTest batch23 28 batch23Tabs[28] = true := by decide +kernel
theorem batch23Stage29 : batchTest batch23 29 batch23Tabs[29] = true := by decide +kernel
theorem batch23Stage30 : batchTest batch23 30 batch23Tabs[30] = true := by decide +kernel
theorem batch23Stage31 : batchTest batch23 31 batch23Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
