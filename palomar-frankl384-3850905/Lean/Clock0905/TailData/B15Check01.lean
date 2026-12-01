module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage8 : batchTest batch15 8 batch15Tabs[8] = true := by decide +kernel
theorem batch15Stage9 : batchTest batch15 9 batch15Tabs[9] = true := by decide +kernel
theorem batch15Stage10 : batchTest batch15 10 batch15Tabs[10] = true := by decide +kernel
theorem batch15Stage11 : batchTest batch15 11 batch15Tabs[11] = true := by decide +kernel
theorem batch15Stage12 : batchTest batch15 12 batch15Tabs[12] = true := by decide +kernel
theorem batch15Stage13 : batchTest batch15 13 batch15Tabs[13] = true := by decide +kernel
theorem batch15Stage14 : batchTest batch15 14 batch15Tabs[14] = true := by decide +kernel
theorem batch15Stage15 : batchTest batch15 15 batch15Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
