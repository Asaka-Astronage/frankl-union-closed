module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage24 : batchTest batch22 24 batch22Tabs[24] = true := by decide +kernel
theorem batch22Stage25 : batchTest batch22 25 batch22Tabs[25] = true := by decide +kernel
theorem batch22Stage26 : batchTest batch22 26 batch22Tabs[26] = true := by decide +kernel
theorem batch22Stage27 : batchTest batch22 27 batch22Tabs[27] = true := by decide +kernel
theorem batch22Stage28 : batchTest batch22 28 batch22Tabs[28] = true := by decide +kernel
theorem batch22Stage29 : batchTest batch22 29 batch22Tabs[29] = true := by decide +kernel
theorem batch22Stage30 : batchTest batch22 30 batch22Tabs[30] = true := by decide +kernel
theorem batch22Stage31 : batchTest batch22 31 batch22Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
