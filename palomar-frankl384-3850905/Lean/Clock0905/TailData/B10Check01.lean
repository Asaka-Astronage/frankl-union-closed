module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage8 : batchTest batch10 8 batch10Tabs[8] = true := by decide +kernel
theorem batch10Stage9 : batchTest batch10 9 batch10Tabs[9] = true := by decide +kernel
theorem batch10Stage10 : batchTest batch10 10 batch10Tabs[10] = true := by decide +kernel
theorem batch10Stage11 : batchTest batch10 11 batch10Tabs[11] = true := by decide +kernel
theorem batch10Stage12 : batchTest batch10 12 batch10Tabs[12] = true := by decide +kernel
theorem batch10Stage13 : batchTest batch10 13 batch10Tabs[13] = true := by decide +kernel
theorem batch10Stage14 : batchTest batch10 14 batch10Tabs[14] = true := by decide +kernel
theorem batch10Stage15 : batchTest batch10 15 batch10Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
