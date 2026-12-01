module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage24 : batchTest batch14 24 batch14Tabs[24] = true := by decide +kernel
theorem batch14Stage25 : batchTest batch14 25 batch14Tabs[25] = true := by decide +kernel
theorem batch14Stage26 : batchTest batch14 26 batch14Tabs[26] = true := by decide +kernel
theorem batch14Stage27 : batchTest batch14 27 batch14Tabs[27] = true := by decide +kernel
theorem batch14Stage28 : batchTest batch14 28 batch14Tabs[28] = true := by decide +kernel
theorem batch14Stage29 : batchTest batch14 29 batch14Tabs[29] = true := by decide +kernel
theorem batch14Stage30 : batchTest batch14 30 batch14Tabs[30] = true := by decide +kernel
theorem batch14Stage31 : batchTest batch14 31 batch14Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
