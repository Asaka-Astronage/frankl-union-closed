module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage8 : batchTest batch16 8 batch16Tabs[8] = true := by decide +kernel
theorem batch16Stage9 : batchTest batch16 9 batch16Tabs[9] = true := by decide +kernel
theorem batch16Stage10 : batchTest batch16 10 batch16Tabs[10] = true := by decide +kernel
theorem batch16Stage11 : batchTest batch16 11 batch16Tabs[11] = true := by decide +kernel
theorem batch16Stage12 : batchTest batch16 12 batch16Tabs[12] = true := by decide +kernel
theorem batch16Stage13 : batchTest batch16 13 batch16Tabs[13] = true := by decide +kernel
theorem batch16Stage14 : batchTest batch16 14 batch16Tabs[14] = true := by decide +kernel
theorem batch16Stage15 : batchTest batch16 15 batch16Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
