module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage8 : batchTest batch24 8 batch24Tabs[8] = true := by decide +kernel
theorem batch24Stage9 : batchTest batch24 9 batch24Tabs[9] = true := by decide +kernel
theorem batch24Stage10 : batchTest batch24 10 batch24Tabs[10] = true := by decide +kernel
theorem batch24Stage11 : batchTest batch24 11 batch24Tabs[11] = true := by decide +kernel
theorem batch24Stage12 : batchTest batch24 12 batch24Tabs[12] = true := by decide +kernel
theorem batch24Stage13 : batchTest batch24 13 batch24Tabs[13] = true := by decide +kernel
theorem batch24Stage14 : batchTest batch24 14 batch24Tabs[14] = true := by decide +kernel
theorem batch24Stage15 : batchTest batch24 15 batch24Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
