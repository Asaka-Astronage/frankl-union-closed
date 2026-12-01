module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage8 : batchTest batch25 8 batch25Tabs[8] = true := by decide +kernel
theorem batch25Stage9 : batchTest batch25 9 batch25Tabs[9] = true := by decide +kernel
theorem batch25Stage10 : batchTest batch25 10 batch25Tabs[10] = true := by decide +kernel
theorem batch25Stage11 : batchTest batch25 11 batch25Tabs[11] = true := by decide +kernel
theorem batch25Stage12 : batchTest batch25 12 batch25Tabs[12] = true := by decide +kernel
theorem batch25Stage13 : batchTest batch25 13 batch25Tabs[13] = true := by decide +kernel
theorem batch25Stage14 : batchTest batch25 14 batch25Tabs[14] = true := by decide +kernel
theorem batch25Stage15 : batchTest batch25 15 batch25Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
