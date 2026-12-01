module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage8 : batchTest batch1 8 batch1Tabs[8] = true := by decide +kernel
theorem batch1Stage9 : batchTest batch1 9 batch1Tabs[9] = true := by decide +kernel
theorem batch1Stage10 : batchTest batch1 10 batch1Tabs[10] = true := by decide +kernel
theorem batch1Stage11 : batchTest batch1 11 batch1Tabs[11] = true := by decide +kernel
theorem batch1Stage12 : batchTest batch1 12 batch1Tabs[12] = true := by decide +kernel
theorem batch1Stage13 : batchTest batch1 13 batch1Tabs[13] = true := by decide +kernel
theorem batch1Stage14 : batchTest batch1 14 batch1Tabs[14] = true := by decide +kernel
theorem batch1Stage15 : batchTest batch1 15 batch1Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
