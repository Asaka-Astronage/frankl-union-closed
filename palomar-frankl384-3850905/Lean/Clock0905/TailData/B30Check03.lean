module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage24 : batchTest batch30 24 batch30Tabs[24] = true := by decide +kernel
theorem batch30Stage25 : batchTest batch30 25 batch30Tabs[25] = true := by decide +kernel
theorem batch30Stage26 : batchTest batch30 26 batch30Tabs[26] = true := by decide +kernel
theorem batch30Stage27 : batchTest batch30 27 batch30Tabs[27] = true := by decide +kernel
theorem batch30Stage28 : batchTest batch30 28 batch30Tabs[28] = true := by decide +kernel
theorem batch30Stage29 : batchTest batch30 29 batch30Tabs[29] = true := by decide +kernel
theorem batch30Stage30 : batchTest batch30 30 batch30Tabs[30] = true := by decide +kernel
theorem batch30Stage31 : batchTest batch30 31 batch30Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
