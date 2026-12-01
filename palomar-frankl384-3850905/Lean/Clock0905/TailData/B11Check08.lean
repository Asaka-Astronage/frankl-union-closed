module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage64 : batchTest batch11 64 batch11Tabs[64] = true := by decide +kernel
theorem batch11Stage65 : batchTest batch11 65 batch11Tabs[65] = true := by decide +kernel
theorem batch11Stage66 : batchTest batch11 66 batch11Tabs[66] = true := by decide +kernel
theorem batch11Stage67 : batchTest batch11 67 batch11Tabs[67] = true := by decide +kernel
theorem batch11Stage68 : batchTest batch11 68 batch11Tabs[68] = true := by decide +kernel
theorem batch11Stage69 : batchTest batch11 69 batch11Tabs[69] = true := by decide +kernel
theorem batch11Stage70 : batchTest batch11 70 batch11Tabs[70] = true := by decide +kernel
theorem batch11Stage71 : batchTest batch11 71 batch11Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
