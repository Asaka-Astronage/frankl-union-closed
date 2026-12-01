module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage8 : batchTest batch14 8 batch14Tabs[8] = true := by decide +kernel
theorem batch14Stage9 : batchTest batch14 9 batch14Tabs[9] = true := by decide +kernel
theorem batch14Stage10 : batchTest batch14 10 batch14Tabs[10] = true := by decide +kernel
theorem batch14Stage11 : batchTest batch14 11 batch14Tabs[11] = true := by decide +kernel
theorem batch14Stage12 : batchTest batch14 12 batch14Tabs[12] = true := by decide +kernel
theorem batch14Stage13 : batchTest batch14 13 batch14Tabs[13] = true := by decide +kernel
theorem batch14Stage14 : batchTest batch14 14 batch14Tabs[14] = true := by decide +kernel
theorem batch14Stage15 : batchTest batch14 15 batch14Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
