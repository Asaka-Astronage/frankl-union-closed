module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage16 : batchTest batch12 16 batch12Tabs[16] = true := by decide +kernel
theorem batch12Stage17 : batchTest batch12 17 batch12Tabs[17] = true := by decide +kernel
theorem batch12Stage18 : batchTest batch12 18 batch12Tabs[18] = true := by decide +kernel
theorem batch12Stage19 : batchTest batch12 19 batch12Tabs[19] = true := by decide +kernel
theorem batch12Stage20 : batchTest batch12 20 batch12Tabs[20] = true := by decide +kernel
theorem batch12Stage21 : batchTest batch12 21 batch12Tabs[21] = true := by decide +kernel
theorem batch12Stage22 : batchTest batch12 22 batch12Tabs[22] = true := by decide +kernel
theorem batch12Stage23 : batchTest batch12 23 batch12Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
