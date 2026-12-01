module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage24 : batchTest batch4 24 batch4Tabs[24] = true := by decide +kernel
theorem batch4Stage25 : batchTest batch4 25 batch4Tabs[25] = true := by decide +kernel
theorem batch4Stage26 : batchTest batch4 26 batch4Tabs[26] = true := by decide +kernel
theorem batch4Stage27 : batchTest batch4 27 batch4Tabs[27] = true := by decide +kernel
theorem batch4Stage28 : batchTest batch4 28 batch4Tabs[28] = true := by decide +kernel
theorem batch4Stage29 : batchTest batch4 29 batch4Tabs[29] = true := by decide +kernel
theorem batch4Stage30 : batchTest batch4 30 batch4Tabs[30] = true := by decide +kernel
theorem batch4Stage31 : batchTest batch4 31 batch4Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
