module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage64 : batchTest batch12 64 batch12Tabs[64] = true := by decide +kernel
theorem batch12Stage65 : batchTest batch12 65 batch12Tabs[65] = true := by decide +kernel
theorem batch12Stage66 : batchTest batch12 66 batch12Tabs[66] = true := by decide +kernel
theorem batch12Stage67 : batchTest batch12 67 batch12Tabs[67] = true := by decide +kernel
theorem batch12Stage68 : batchTest batch12 68 batch12Tabs[68] = true := by decide +kernel
theorem batch12Stage69 : batchTest batch12 69 batch12Tabs[69] = true := by decide +kernel
theorem batch12Stage70 : batchTest batch12 70 batch12Tabs[70] = true := by decide +kernel
theorem batch12Stage71 : batchTest batch12 71 batch12Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
