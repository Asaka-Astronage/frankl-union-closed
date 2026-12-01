module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage8 : batchTest batch6 8 batch6Tabs[8] = true := by decide +kernel
theorem batch6Stage9 : batchTest batch6 9 batch6Tabs[9] = true := by decide +kernel
theorem batch6Stage10 : batchTest batch6 10 batch6Tabs[10] = true := by decide +kernel
theorem batch6Stage11 : batchTest batch6 11 batch6Tabs[11] = true := by decide +kernel
theorem batch6Stage12 : batchTest batch6 12 batch6Tabs[12] = true := by decide +kernel
theorem batch6Stage13 : batchTest batch6 13 batch6Tabs[13] = true := by decide +kernel
theorem batch6Stage14 : batchTest batch6 14 batch6Tabs[14] = true := by decide +kernel
theorem batch6Stage15 : batchTest batch6 15 batch6Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
