module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage16 : batchTest batch19 16 batch19Tabs[16] = true := by decide +kernel
theorem batch19Stage17 : batchTest batch19 17 batch19Tabs[17] = true := by decide +kernel
theorem batch19Stage18 : batchTest batch19 18 batch19Tabs[18] = true := by decide +kernel
theorem batch19Stage19 : batchTest batch19 19 batch19Tabs[19] = true := by decide +kernel
theorem batch19Stage20 : batchTest batch19 20 batch19Tabs[20] = true := by decide +kernel
theorem batch19Stage21 : batchTest batch19 21 batch19Tabs[21] = true := by decide +kernel
theorem batch19Stage22 : batchTest batch19 22 batch19Tabs[22] = true := by decide +kernel
theorem batch19Stage23 : batchTest batch19 23 batch19Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
