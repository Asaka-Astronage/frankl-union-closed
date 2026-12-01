module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage32 : batchTest batch12 32 batch12Tabs[32] = true := by decide +kernel
theorem batch12Stage33 : batchTest batch12 33 batch12Tabs[33] = true := by decide +kernel
theorem batch12Stage34 : batchTest batch12 34 batch12Tabs[34] = true := by decide +kernel
theorem batch12Stage35 : batchTest batch12 35 batch12Tabs[35] = true := by decide +kernel
theorem batch12Stage36 : batchTest batch12 36 batch12Tabs[36] = true := by decide +kernel
theorem batch12Stage37 : batchTest batch12 37 batch12Tabs[37] = true := by decide +kernel
theorem batch12Stage38 : batchTest batch12 38 batch12Tabs[38] = true := by decide +kernel
theorem batch12Stage39 : batchTest batch12 39 batch12Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
