module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage24 : batchTest batch1 24 batch1Tabs[24] = true := by decide +kernel
theorem batch1Stage25 : batchTest batch1 25 batch1Tabs[25] = true := by decide +kernel
theorem batch1Stage26 : batchTest batch1 26 batch1Tabs[26] = true := by decide +kernel
theorem batch1Stage27 : batchTest batch1 27 batch1Tabs[27] = true := by decide +kernel
theorem batch1Stage28 : batchTest batch1 28 batch1Tabs[28] = true := by decide +kernel
theorem batch1Stage29 : batchTest batch1 29 batch1Tabs[29] = true := by decide +kernel
theorem batch1Stage30 : batchTest batch1 30 batch1Tabs[30] = true := by decide +kernel
theorem batch1Stage31 : batchTest batch1 31 batch1Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
