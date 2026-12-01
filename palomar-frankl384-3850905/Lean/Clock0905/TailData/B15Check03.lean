module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage24 : batchTest batch15 24 batch15Tabs[24] = true := by decide +kernel
theorem batch15Stage25 : batchTest batch15 25 batch15Tabs[25] = true := by decide +kernel
theorem batch15Stage26 : batchTest batch15 26 batch15Tabs[26] = true := by decide +kernel
theorem batch15Stage27 : batchTest batch15 27 batch15Tabs[27] = true := by decide +kernel
theorem batch15Stage28 : batchTest batch15 28 batch15Tabs[28] = true := by decide +kernel
theorem batch15Stage29 : batchTest batch15 29 batch15Tabs[29] = true := by decide +kernel
theorem batch15Stage30 : batchTest batch15 30 batch15Tabs[30] = true := by decide +kernel
theorem batch15Stage31 : batchTest batch15 31 batch15Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
