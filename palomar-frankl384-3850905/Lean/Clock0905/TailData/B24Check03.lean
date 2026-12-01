module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage24 : batchTest batch24 24 batch24Tabs[24] = true := by decide +kernel
theorem batch24Stage25 : batchTest batch24 25 batch24Tabs[25] = true := by decide +kernel
theorem batch24Stage26 : batchTest batch24 26 batch24Tabs[26] = true := by decide +kernel
theorem batch24Stage27 : batchTest batch24 27 batch24Tabs[27] = true := by decide +kernel
theorem batch24Stage28 : batchTest batch24 28 batch24Tabs[28] = true := by decide +kernel
theorem batch24Stage29 : batchTest batch24 29 batch24Tabs[29] = true := by decide +kernel
theorem batch24Stage30 : batchTest batch24 30 batch24Tabs[30] = true := by decide +kernel
theorem batch24Stage31 : batchTest batch24 31 batch24Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
