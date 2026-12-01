module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage24 : batchTest batch6 24 batch6Tabs[24] = true := by decide +kernel
theorem batch6Stage25 : batchTest batch6 25 batch6Tabs[25] = true := by decide +kernel
theorem batch6Stage26 : batchTest batch6 26 batch6Tabs[26] = true := by decide +kernel
theorem batch6Stage27 : batchTest batch6 27 batch6Tabs[27] = true := by decide +kernel
theorem batch6Stage28 : batchTest batch6 28 batch6Tabs[28] = true := by decide +kernel
theorem batch6Stage29 : batchTest batch6 29 batch6Tabs[29] = true := by decide +kernel
theorem batch6Stage30 : batchTest batch6 30 batch6Tabs[30] = true := by decide +kernel
theorem batch6Stage31 : batchTest batch6 31 batch6Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
