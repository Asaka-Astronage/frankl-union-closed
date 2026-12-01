module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage8 : batchTest batch18 8 batch18Tabs[8] = true := by decide +kernel
theorem batch18Stage9 : batchTest batch18 9 batch18Tabs[9] = true := by decide +kernel
theorem batch18Stage10 : batchTest batch18 10 batch18Tabs[10] = true := by decide +kernel
theorem batch18Stage11 : batchTest batch18 11 batch18Tabs[11] = true := by decide +kernel
theorem batch18Stage12 : batchTest batch18 12 batch18Tabs[12] = true := by decide +kernel
theorem batch18Stage13 : batchTest batch18 13 batch18Tabs[13] = true := by decide +kernel
theorem batch18Stage14 : batchTest batch18 14 batch18Tabs[14] = true := by decide +kernel
theorem batch18Stage15 : batchTest batch18 15 batch18Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
