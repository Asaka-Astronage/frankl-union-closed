module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage32 : batchTest batch11 32 batch11Tabs[32] = true := by decide +kernel
theorem batch11Stage33 : batchTest batch11 33 batch11Tabs[33] = true := by decide +kernel
theorem batch11Stage34 : batchTest batch11 34 batch11Tabs[34] = true := by decide +kernel
theorem batch11Stage35 : batchTest batch11 35 batch11Tabs[35] = true := by decide +kernel
theorem batch11Stage36 : batchTest batch11 36 batch11Tabs[36] = true := by decide +kernel
theorem batch11Stage37 : batchTest batch11 37 batch11Tabs[37] = true := by decide +kernel
theorem batch11Stage38 : batchTest batch11 38 batch11Tabs[38] = true := by decide +kernel
theorem batch11Stage39 : batchTest batch11 39 batch11Tabs[39] = true := by decide +kernel

end Frankl.Clock0905.Data
