module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage8 : batchTest batch5 8 batch5Tabs[8] = true := by decide +kernel
theorem batch5Stage9 : batchTest batch5 9 batch5Tabs[9] = true := by decide +kernel
theorem batch5Stage10 : batchTest batch5 10 batch5Tabs[10] = true := by decide +kernel
theorem batch5Stage11 : batchTest batch5 11 batch5Tabs[11] = true := by decide +kernel
theorem batch5Stage12 : batchTest batch5 12 batch5Tabs[12] = true := by decide +kernel
theorem batch5Stage13 : batchTest batch5 13 batch5Tabs[13] = true := by decide +kernel
theorem batch5Stage14 : batchTest batch5 14 batch5Tabs[14] = true := by decide +kernel
theorem batch5Stage15 : batchTest batch5 15 batch5Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
