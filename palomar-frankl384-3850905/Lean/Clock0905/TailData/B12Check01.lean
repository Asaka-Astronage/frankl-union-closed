module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage8 : batchTest batch12 8 batch12Tabs[8] = true := by decide +kernel
theorem batch12Stage9 : batchTest batch12 9 batch12Tabs[9] = true := by decide +kernel
theorem batch12Stage10 : batchTest batch12 10 batch12Tabs[10] = true := by decide +kernel
theorem batch12Stage11 : batchTest batch12 11 batch12Tabs[11] = true := by decide +kernel
theorem batch12Stage12 : batchTest batch12 12 batch12Tabs[12] = true := by decide +kernel
theorem batch12Stage13 : batchTest batch12 13 batch12Tabs[13] = true := by decide +kernel
theorem batch12Stage14 : batchTest batch12 14 batch12Tabs[14] = true := by decide +kernel
theorem batch12Stage15 : batchTest batch12 15 batch12Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
