module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage8 : batchTest batch22 8 batch22Tabs[8] = true := by decide +kernel
theorem batch22Stage9 : batchTest batch22 9 batch22Tabs[9] = true := by decide +kernel
theorem batch22Stage10 : batchTest batch22 10 batch22Tabs[10] = true := by decide +kernel
theorem batch22Stage11 : batchTest batch22 11 batch22Tabs[11] = true := by decide +kernel
theorem batch22Stage12 : batchTest batch22 12 batch22Tabs[12] = true := by decide +kernel
theorem batch22Stage13 : batchTest batch22 13 batch22Tabs[13] = true := by decide +kernel
theorem batch22Stage14 : batchTest batch22 14 batch22Tabs[14] = true := by decide +kernel
theorem batch22Stage15 : batchTest batch22 15 batch22Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
