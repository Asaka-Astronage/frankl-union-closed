module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage8 : batchTest batch17 8 batch17Tabs[8] = true := by decide +kernel
theorem batch17Stage9 : batchTest batch17 9 batch17Tabs[9] = true := by decide +kernel
theorem batch17Stage10 : batchTest batch17 10 batch17Tabs[10] = true := by decide +kernel
theorem batch17Stage11 : batchTest batch17 11 batch17Tabs[11] = true := by decide +kernel
theorem batch17Stage12 : batchTest batch17 12 batch17Tabs[12] = true := by decide +kernel
theorem batch17Stage13 : batchTest batch17 13 batch17Tabs[13] = true := by decide +kernel
theorem batch17Stage14 : batchTest batch17 14 batch17Tabs[14] = true := by decide +kernel
theorem batch17Stage15 : batchTest batch17 15 batch17Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
