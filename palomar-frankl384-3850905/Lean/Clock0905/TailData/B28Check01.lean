module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage8 : batchTest batch28 8 batch28Tabs[8] = true := by decide +kernel
theorem batch28Stage9 : batchTest batch28 9 batch28Tabs[9] = true := by decide +kernel
theorem batch28Stage10 : batchTest batch28 10 batch28Tabs[10] = true := by decide +kernel
theorem batch28Stage11 : batchTest batch28 11 batch28Tabs[11] = true := by decide +kernel
theorem batch28Stage12 : batchTest batch28 12 batch28Tabs[12] = true := by decide +kernel
theorem batch28Stage13 : batchTest batch28 13 batch28Tabs[13] = true := by decide +kernel
theorem batch28Stage14 : batchTest batch28 14 batch28Tabs[14] = true := by decide +kernel
theorem batch28Stage15 : batchTest batch28 15 batch28Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
