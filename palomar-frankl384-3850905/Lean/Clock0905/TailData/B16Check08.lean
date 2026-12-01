module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage64 : batchTest batch16 64 batch16Tabs[64] = true := by decide +kernel
theorem batch16Stage65 : batchTest batch16 65 batch16Tabs[65] = true := by decide +kernel
theorem batch16Stage66 : batchTest batch16 66 batch16Tabs[66] = true := by decide +kernel
theorem batch16Stage67 : batchTest batch16 67 batch16Tabs[67] = true := by decide +kernel
theorem batch16Stage68 : batchTest batch16 68 batch16Tabs[68] = true := by decide +kernel
theorem batch16Stage69 : batchTest batch16 69 batch16Tabs[69] = true := by decide +kernel
theorem batch16Stage70 : batchTest batch16 70 batch16Tabs[70] = true := by decide +kernel
theorem batch16Stage71 : batchTest batch16 71 batch16Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
