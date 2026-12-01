module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage24 : batchTest batch10 24 batch10Tabs[24] = true := by decide +kernel
theorem batch10Stage25 : batchTest batch10 25 batch10Tabs[25] = true := by decide +kernel
theorem batch10Stage26 : batchTest batch10 26 batch10Tabs[26] = true := by decide +kernel
theorem batch10Stage27 : batchTest batch10 27 batch10Tabs[27] = true := by decide +kernel
theorem batch10Stage28 : batchTest batch10 28 batch10Tabs[28] = true := by decide +kernel
theorem batch10Stage29 : batchTest batch10 29 batch10Tabs[29] = true := by decide +kernel
theorem batch10Stage30 : batchTest batch10 30 batch10Tabs[30] = true := by decide +kernel
theorem batch10Stage31 : batchTest batch10 31 batch10Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
