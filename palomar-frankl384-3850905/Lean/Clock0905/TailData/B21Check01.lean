module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage8 : batchTest batch21 8 batch21Tabs[8] = true := by decide +kernel
theorem batch21Stage9 : batchTest batch21 9 batch21Tabs[9] = true := by decide +kernel
theorem batch21Stage10 : batchTest batch21 10 batch21Tabs[10] = true := by decide +kernel
theorem batch21Stage11 : batchTest batch21 11 batch21Tabs[11] = true := by decide +kernel
theorem batch21Stage12 : batchTest batch21 12 batch21Tabs[12] = true := by decide +kernel
theorem batch21Stage13 : batchTest batch21 13 batch21Tabs[13] = true := by decide +kernel
theorem batch21Stage14 : batchTest batch21 14 batch21Tabs[14] = true := by decide +kernel
theorem batch21Stage15 : batchTest batch21 15 batch21Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
