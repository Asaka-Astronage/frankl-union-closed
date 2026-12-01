module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage24 : batchTest batch29 24 batch29Tabs[24] = true := by decide +kernel
theorem batch29Stage25 : batchTest batch29 25 batch29Tabs[25] = true := by decide +kernel
theorem batch29Stage26 : batchTest batch29 26 batch29Tabs[26] = true := by decide +kernel
theorem batch29Stage27 : batchTest batch29 27 batch29Tabs[27] = true := by decide +kernel
theorem batch29Stage28 : batchTest batch29 28 batch29Tabs[28] = true := by decide +kernel
theorem batch29Stage29 : batchTest batch29 29 batch29Tabs[29] = true := by decide +kernel
theorem batch29Stage30 : batchTest batch29 30 batch29Tabs[30] = true := by decide +kernel
theorem batch29Stage31 : batchTest batch29 31 batch29Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
