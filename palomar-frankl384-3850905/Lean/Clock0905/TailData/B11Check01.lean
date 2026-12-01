module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage8 : batchTest batch11 8 batch11Tabs[8] = true := by decide +kernel
theorem batch11Stage9 : batchTest batch11 9 batch11Tabs[9] = true := by decide +kernel
theorem batch11Stage10 : batchTest batch11 10 batch11Tabs[10] = true := by decide +kernel
theorem batch11Stage11 : batchTest batch11 11 batch11Tabs[11] = true := by decide +kernel
theorem batch11Stage12 : batchTest batch11 12 batch11Tabs[12] = true := by decide +kernel
theorem batch11Stage13 : batchTest batch11 13 batch11Tabs[13] = true := by decide +kernel
theorem batch11Stage14 : batchTest batch11 14 batch11Tabs[14] = true := by decide +kernel
theorem batch11Stage15 : batchTest batch11 15 batch11Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
