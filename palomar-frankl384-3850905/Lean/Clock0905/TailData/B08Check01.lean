module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage8 : batchTest batch8 8 batch8Tabs[8] = true := by decide +kernel
theorem batch8Stage9 : batchTest batch8 9 batch8Tabs[9] = true := by decide +kernel
theorem batch8Stage10 : batchTest batch8 10 batch8Tabs[10] = true := by decide +kernel
theorem batch8Stage11 : batchTest batch8 11 batch8Tabs[11] = true := by decide +kernel
theorem batch8Stage12 : batchTest batch8 12 batch8Tabs[12] = true := by decide +kernel
theorem batch8Stage13 : batchTest batch8 13 batch8Tabs[13] = true := by decide +kernel
theorem batch8Stage14 : batchTest batch8 14 batch8Tabs[14] = true := by decide +kernel
theorem batch8Stage15 : batchTest batch8 15 batch8Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
