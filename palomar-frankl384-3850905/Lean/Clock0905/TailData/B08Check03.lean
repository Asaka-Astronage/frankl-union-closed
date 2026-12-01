module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage24 : batchTest batch8 24 batch8Tabs[24] = true := by decide +kernel
theorem batch8Stage25 : batchTest batch8 25 batch8Tabs[25] = true := by decide +kernel
theorem batch8Stage26 : batchTest batch8 26 batch8Tabs[26] = true := by decide +kernel
theorem batch8Stage27 : batchTest batch8 27 batch8Tabs[27] = true := by decide +kernel
theorem batch8Stage28 : batchTest batch8 28 batch8Tabs[28] = true := by decide +kernel
theorem batch8Stage29 : batchTest batch8 29 batch8Tabs[29] = true := by decide +kernel
theorem batch8Stage30 : batchTest batch8 30 batch8Tabs[30] = true := by decide +kernel
theorem batch8Stage31 : batchTest batch8 31 batch8Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
