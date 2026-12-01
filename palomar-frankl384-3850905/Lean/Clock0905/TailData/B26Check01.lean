module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage8 : batchTest batch26 8 batch26Tabs[8] = true := by decide +kernel
theorem batch26Stage9 : batchTest batch26 9 batch26Tabs[9] = true := by decide +kernel
theorem batch26Stage10 : batchTest batch26 10 batch26Tabs[10] = true := by decide +kernel
theorem batch26Stage11 : batchTest batch26 11 batch26Tabs[11] = true := by decide +kernel
theorem batch26Stage12 : batchTest batch26 12 batch26Tabs[12] = true := by decide +kernel
theorem batch26Stage13 : batchTest batch26 13 batch26Tabs[13] = true := by decide +kernel
theorem batch26Stage14 : batchTest batch26 14 batch26Tabs[14] = true := by decide +kernel
theorem batch26Stage15 : batchTest batch26 15 batch26Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
