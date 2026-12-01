module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage24 : batchTest batch20 24 batch20Tabs[24] = true := by decide +kernel
theorem batch20Stage25 : batchTest batch20 25 batch20Tabs[25] = true := by decide +kernel
theorem batch20Stage26 : batchTest batch20 26 batch20Tabs[26] = true := by decide +kernel
theorem batch20Stage27 : batchTest batch20 27 batch20Tabs[27] = true := by decide +kernel
theorem batch20Stage28 : batchTest batch20 28 batch20Tabs[28] = true := by decide +kernel
theorem batch20Stage29 : batchTest batch20 29 batch20Tabs[29] = true := by decide +kernel
theorem batch20Stage30 : batchTest batch20 30 batch20Tabs[30] = true := by decide +kernel
theorem batch20Stage31 : batchTest batch20 31 batch20Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
