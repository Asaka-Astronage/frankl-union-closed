module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage8 : batchTest batch13 8 batch13Tabs[8] = true := by decide +kernel
theorem batch13Stage9 : batchTest batch13 9 batch13Tabs[9] = true := by decide +kernel
theorem batch13Stage10 : batchTest batch13 10 batch13Tabs[10] = true := by decide +kernel
theorem batch13Stage11 : batchTest batch13 11 batch13Tabs[11] = true := by decide +kernel
theorem batch13Stage12 : batchTest batch13 12 batch13Tabs[12] = true := by decide +kernel
theorem batch13Stage13 : batchTest batch13 13 batch13Tabs[13] = true := by decide +kernel
theorem batch13Stage14 : batchTest batch13 14 batch13Tabs[14] = true := by decide +kernel
theorem batch13Stage15 : batchTest batch13 15 batch13Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
