module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage8 : batchTest batch30 8 batch30Tabs[8] = true := by decide +kernel
theorem batch30Stage9 : batchTest batch30 9 batch30Tabs[9] = true := by decide +kernel
theorem batch30Stage10 : batchTest batch30 10 batch30Tabs[10] = true := by decide +kernel
theorem batch30Stage11 : batchTest batch30 11 batch30Tabs[11] = true := by decide +kernel
theorem batch30Stage12 : batchTest batch30 12 batch30Tabs[12] = true := by decide +kernel
theorem batch30Stage13 : batchTest batch30 13 batch30Tabs[13] = true := by decide +kernel
theorem batch30Stage14 : batchTest batch30 14 batch30Tabs[14] = true := by decide +kernel
theorem batch30Stage15 : batchTest batch30 15 batch30Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
