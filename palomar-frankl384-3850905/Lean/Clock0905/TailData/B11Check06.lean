module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage48 : batchTest batch11 48 batch11Tabs[48] = true := by decide +kernel
theorem batch11Stage49 : batchTest batch11 49 batch11Tabs[49] = true := by decide +kernel
theorem batch11Stage50 : batchTest batch11 50 batch11Tabs[50] = true := by decide +kernel
theorem batch11Stage51 : batchTest batch11 51 batch11Tabs[51] = true := by decide +kernel
theorem batch11Stage52 : batchTest batch11 52 batch11Tabs[52] = true := by decide +kernel
theorem batch11Stage53 : batchTest batch11 53 batch11Tabs[53] = true := by decide +kernel
theorem batch11Stage54 : batchTest batch11 54 batch11Tabs[54] = true := by decide +kernel
theorem batch11Stage55 : batchTest batch11 55 batch11Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
