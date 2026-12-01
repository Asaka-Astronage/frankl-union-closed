module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage8 : batchTest batch29 8 batch29Tabs[8] = true := by decide +kernel
theorem batch29Stage9 : batchTest batch29 9 batch29Tabs[9] = true := by decide +kernel
theorem batch29Stage10 : batchTest batch29 10 batch29Tabs[10] = true := by decide +kernel
theorem batch29Stage11 : batchTest batch29 11 batch29Tabs[11] = true := by decide +kernel
theorem batch29Stage12 : batchTest batch29 12 batch29Tabs[12] = true := by decide +kernel
theorem batch29Stage13 : batchTest batch29 13 batch29Tabs[13] = true := by decide +kernel
theorem batch29Stage14 : batchTest batch29 14 batch29Tabs[14] = true := by decide +kernel
theorem batch29Stage15 : batchTest batch29 15 batch29Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
