module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage24 : batchTest batch28 24 batch28Tabs[24] = true := by decide +kernel
theorem batch28Stage25 : batchTest batch28 25 batch28Tabs[25] = true := by decide +kernel
theorem batch28Stage26 : batchTest batch28 26 batch28Tabs[26] = true := by decide +kernel
theorem batch28Stage27 : batchTest batch28 27 batch28Tabs[27] = true := by decide +kernel
theorem batch28Stage28 : batchTest batch28 28 batch28Tabs[28] = true := by decide +kernel
theorem batch28Stage29 : batchTest batch28 29 batch28Tabs[29] = true := by decide +kernel
theorem batch28Stage30 : batchTest batch28 30 batch28Tabs[30] = true := by decide +kernel
theorem batch28Stage31 : batchTest batch28 31 batch28Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
