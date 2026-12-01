module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage24 : batchTest batch18 24 batch18Tabs[24] = true := by decide +kernel
theorem batch18Stage25 : batchTest batch18 25 batch18Tabs[25] = true := by decide +kernel
theorem batch18Stage26 : batchTest batch18 26 batch18Tabs[26] = true := by decide +kernel
theorem batch18Stage27 : batchTest batch18 27 batch18Tabs[27] = true := by decide +kernel
theorem batch18Stage28 : batchTest batch18 28 batch18Tabs[28] = true := by decide +kernel
theorem batch18Stage29 : batchTest batch18 29 batch18Tabs[29] = true := by decide +kernel
theorem batch18Stage30 : batchTest batch18 30 batch18Tabs[30] = true := by decide +kernel
theorem batch18Stage31 : batchTest batch18 31 batch18Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
