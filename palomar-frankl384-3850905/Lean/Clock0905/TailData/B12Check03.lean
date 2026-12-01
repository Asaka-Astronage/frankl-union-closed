module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage24 : batchTest batch12 24 batch12Tabs[24] = true := by decide +kernel
theorem batch12Stage25 : batchTest batch12 25 batch12Tabs[25] = true := by decide +kernel
theorem batch12Stage26 : batchTest batch12 26 batch12Tabs[26] = true := by decide +kernel
theorem batch12Stage27 : batchTest batch12 27 batch12Tabs[27] = true := by decide +kernel
theorem batch12Stage28 : batchTest batch12 28 batch12Tabs[28] = true := by decide +kernel
theorem batch12Stage29 : batchTest batch12 29 batch12Tabs[29] = true := by decide +kernel
theorem batch12Stage30 : batchTest batch12 30 batch12Tabs[30] = true := by decide +kernel
theorem batch12Stage31 : batchTest batch12 31 batch12Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
