module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage8 : batchTest batch7 8 batch7Tabs[8] = true := by decide +kernel
theorem batch7Stage9 : batchTest batch7 9 batch7Tabs[9] = true := by decide +kernel
theorem batch7Stage10 : batchTest batch7 10 batch7Tabs[10] = true := by decide +kernel
theorem batch7Stage11 : batchTest batch7 11 batch7Tabs[11] = true := by decide +kernel
theorem batch7Stage12 : batchTest batch7 12 batch7Tabs[12] = true := by decide +kernel
theorem batch7Stage13 : batchTest batch7 13 batch7Tabs[13] = true := by decide +kernel
theorem batch7Stage14 : batchTest batch7 14 batch7Tabs[14] = true := by decide +kernel
theorem batch7Stage15 : batchTest batch7 15 batch7Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
