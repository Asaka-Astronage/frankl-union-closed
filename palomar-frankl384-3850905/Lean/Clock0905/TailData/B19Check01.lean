module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage8 : batchTest batch19 8 batch19Tabs[8] = true := by decide +kernel
theorem batch19Stage9 : batchTest batch19 9 batch19Tabs[9] = true := by decide +kernel
theorem batch19Stage10 : batchTest batch19 10 batch19Tabs[10] = true := by decide +kernel
theorem batch19Stage11 : batchTest batch19 11 batch19Tabs[11] = true := by decide +kernel
theorem batch19Stage12 : batchTest batch19 12 batch19Tabs[12] = true := by decide +kernel
theorem batch19Stage13 : batchTest batch19 13 batch19Tabs[13] = true := by decide +kernel
theorem batch19Stage14 : batchTest batch19 14 batch19Tabs[14] = true := by decide +kernel
theorem batch19Stage15 : batchTest batch19 15 batch19Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
