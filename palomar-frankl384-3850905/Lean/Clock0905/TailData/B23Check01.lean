module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage8 : batchTest batch23 8 batch23Tabs[8] = true := by decide +kernel
theorem batch23Stage9 : batchTest batch23 9 batch23Tabs[9] = true := by decide +kernel
theorem batch23Stage10 : batchTest batch23 10 batch23Tabs[10] = true := by decide +kernel
theorem batch23Stage11 : batchTest batch23 11 batch23Tabs[11] = true := by decide +kernel
theorem batch23Stage12 : batchTest batch23 12 batch23Tabs[12] = true := by decide +kernel
theorem batch23Stage13 : batchTest batch23 13 batch23Tabs[13] = true := by decide +kernel
theorem batch23Stage14 : batchTest batch23 14 batch23Tabs[14] = true := by decide +kernel
theorem batch23Stage15 : batchTest batch23 15 batch23Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
