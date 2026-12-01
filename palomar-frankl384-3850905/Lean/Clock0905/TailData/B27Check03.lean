module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage24 : batchTest batch27 24 batch27Tabs[24] = true := by decide +kernel
theorem batch27Stage25 : batchTest batch27 25 batch27Tabs[25] = true := by decide +kernel
theorem batch27Stage26 : batchTest batch27 26 batch27Tabs[26] = true := by decide +kernel
theorem batch27Stage27 : batchTest batch27 27 batch27Tabs[27] = true := by decide +kernel
theorem batch27Stage28 : batchTest batch27 28 batch27Tabs[28] = true := by decide +kernel
theorem batch27Stage29 : batchTest batch27 29 batch27Tabs[29] = true := by decide +kernel
theorem batch27Stage30 : batchTest batch27 30 batch27Tabs[30] = true := by decide +kernel
theorem batch27Stage31 : batchTest batch27 31 batch27Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
