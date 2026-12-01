module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage8 : batchTest batch20 8 batch20Tabs[8] = true := by decide +kernel
theorem batch20Stage9 : batchTest batch20 9 batch20Tabs[9] = true := by decide +kernel
theorem batch20Stage10 : batchTest batch20 10 batch20Tabs[10] = true := by decide +kernel
theorem batch20Stage11 : batchTest batch20 11 batch20Tabs[11] = true := by decide +kernel
theorem batch20Stage12 : batchTest batch20 12 batch20Tabs[12] = true := by decide +kernel
theorem batch20Stage13 : batchTest batch20 13 batch20Tabs[13] = true := by decide +kernel
theorem batch20Stage14 : batchTest batch20 14 batch20Tabs[14] = true := by decide +kernel
theorem batch20Stage15 : batchTest batch20 15 batch20Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
