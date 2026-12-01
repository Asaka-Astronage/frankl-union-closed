module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage24 : batchTest batch21 24 batch21Tabs[24] = true := by decide +kernel
theorem batch21Stage25 : batchTest batch21 25 batch21Tabs[25] = true := by decide +kernel
theorem batch21Stage26 : batchTest batch21 26 batch21Tabs[26] = true := by decide +kernel
theorem batch21Stage27 : batchTest batch21 27 batch21Tabs[27] = true := by decide +kernel
theorem batch21Stage28 : batchTest batch21 28 batch21Tabs[28] = true := by decide +kernel
theorem batch21Stage29 : batchTest batch21 29 batch21Tabs[29] = true := by decide +kernel
theorem batch21Stage30 : batchTest batch21 30 batch21Tabs[30] = true := by decide +kernel
theorem batch21Stage31 : batchTest batch21 31 batch21Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
