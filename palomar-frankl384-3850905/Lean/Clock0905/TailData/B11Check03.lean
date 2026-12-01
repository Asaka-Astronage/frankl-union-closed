module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage24 : batchTest batch11 24 batch11Tabs[24] = true := by decide +kernel
theorem batch11Stage25 : batchTest batch11 25 batch11Tabs[25] = true := by decide +kernel
theorem batch11Stage26 : batchTest batch11 26 batch11Tabs[26] = true := by decide +kernel
theorem batch11Stage27 : batchTest batch11 27 batch11Tabs[27] = true := by decide +kernel
theorem batch11Stage28 : batchTest batch11 28 batch11Tabs[28] = true := by decide +kernel
theorem batch11Stage29 : batchTest batch11 29 batch11Tabs[29] = true := by decide +kernel
theorem batch11Stage30 : batchTest batch11 30 batch11Tabs[30] = true := by decide +kernel
theorem batch11Stage31 : batchTest batch11 31 batch11Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
