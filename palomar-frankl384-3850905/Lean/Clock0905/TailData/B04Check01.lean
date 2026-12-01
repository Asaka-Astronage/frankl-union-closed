module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage8 : batchTest batch4 8 batch4Tabs[8] = true := by decide +kernel
theorem batch4Stage9 : batchTest batch4 9 batch4Tabs[9] = true := by decide +kernel
theorem batch4Stage10 : batchTest batch4 10 batch4Tabs[10] = true := by decide +kernel
theorem batch4Stage11 : batchTest batch4 11 batch4Tabs[11] = true := by decide +kernel
theorem batch4Stage12 : batchTest batch4 12 batch4Tabs[12] = true := by decide +kernel
theorem batch4Stage13 : batchTest batch4 13 batch4Tabs[13] = true := by decide +kernel
theorem batch4Stage14 : batchTest batch4 14 batch4Tabs[14] = true := by decide +kernel
theorem batch4Stage15 : batchTest batch4 15 batch4Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
