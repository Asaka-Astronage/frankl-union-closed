module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage8 : batchTest batch9 8 batch9Tabs[8] = true := by decide +kernel
theorem batch9Stage9 : batchTest batch9 9 batch9Tabs[9] = true := by decide +kernel
theorem batch9Stage10 : batchTest batch9 10 batch9Tabs[10] = true := by decide +kernel
theorem batch9Stage11 : batchTest batch9 11 batch9Tabs[11] = true := by decide +kernel
theorem batch9Stage12 : batchTest batch9 12 batch9Tabs[12] = true := by decide +kernel
theorem batch9Stage13 : batchTest batch9 13 batch9Tabs[13] = true := by decide +kernel
theorem batch9Stage14 : batchTest batch9 14 batch9Tabs[14] = true := by decide +kernel
theorem batch9Stage15 : batchTest batch9 15 batch9Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
