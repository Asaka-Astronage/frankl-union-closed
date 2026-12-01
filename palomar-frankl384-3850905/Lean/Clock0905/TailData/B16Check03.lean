module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage24 : batchTest batch16 24 batch16Tabs[24] = true := by decide +kernel
theorem batch16Stage25 : batchTest batch16 25 batch16Tabs[25] = true := by decide +kernel
theorem batch16Stage26 : batchTest batch16 26 batch16Tabs[26] = true := by decide +kernel
theorem batch16Stage27 : batchTest batch16 27 batch16Tabs[27] = true := by decide +kernel
theorem batch16Stage28 : batchTest batch16 28 batch16Tabs[28] = true := by decide +kernel
theorem batch16Stage29 : batchTest batch16 29 batch16Tabs[29] = true := by decide +kernel
theorem batch16Stage30 : batchTest batch16 30 batch16Tabs[30] = true := by decide +kernel
theorem batch16Stage31 : batchTest batch16 31 batch16Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
