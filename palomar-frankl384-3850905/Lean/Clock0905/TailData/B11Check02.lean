module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage16 : batchTest batch11 16 batch11Tabs[16] = true := by decide +kernel
theorem batch11Stage17 : batchTest batch11 17 batch11Tabs[17] = true := by decide +kernel
theorem batch11Stage18 : batchTest batch11 18 batch11Tabs[18] = true := by decide +kernel
theorem batch11Stage19 : batchTest batch11 19 batch11Tabs[19] = true := by decide +kernel
theorem batch11Stage20 : batchTest batch11 20 batch11Tabs[20] = true := by decide +kernel
theorem batch11Stage21 : batchTest batch11 21 batch11Tabs[21] = true := by decide +kernel
theorem batch11Stage22 : batchTest batch11 22 batch11Tabs[22] = true := by decide +kernel
theorem batch11Stage23 : batchTest batch11 23 batch11Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
