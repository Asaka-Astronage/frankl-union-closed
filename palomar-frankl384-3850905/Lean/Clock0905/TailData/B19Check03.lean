module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage24 : batchTest batch19 24 batch19Tabs[24] = true := by decide +kernel
theorem batch19Stage25 : batchTest batch19 25 batch19Tabs[25] = true := by decide +kernel
theorem batch19Stage26 : batchTest batch19 26 batch19Tabs[26] = true := by decide +kernel
theorem batch19Stage27 : batchTest batch19 27 batch19Tabs[27] = true := by decide +kernel
theorem batch19Stage28 : batchTest batch19 28 batch19Tabs[28] = true := by decide +kernel
theorem batch19Stage29 : batchTest batch19 29 batch19Tabs[29] = true := by decide +kernel
theorem batch19Stage30 : batchTest batch19 30 batch19Tabs[30] = true := by decide +kernel
theorem batch19Stage31 : batchTest batch19 31 batch19Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
