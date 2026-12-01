module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage24 : batchTest batch5 24 batch5Tabs[24] = true := by decide +kernel
theorem batch5Stage25 : batchTest batch5 25 batch5Tabs[25] = true := by decide +kernel
theorem batch5Stage26 : batchTest batch5 26 batch5Tabs[26] = true := by decide +kernel
theorem batch5Stage27 : batchTest batch5 27 batch5Tabs[27] = true := by decide +kernel
theorem batch5Stage28 : batchTest batch5 28 batch5Tabs[28] = true := by decide +kernel
theorem batch5Stage29 : batchTest batch5 29 batch5Tabs[29] = true := by decide +kernel
theorem batch5Stage30 : batchTest batch5 30 batch5Tabs[30] = true := by decide +kernel
theorem batch5Stage31 : batchTest batch5 31 batch5Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
