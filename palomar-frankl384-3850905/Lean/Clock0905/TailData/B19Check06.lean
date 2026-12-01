module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage48 : batchTest batch19 48 batch19Tabs[48] = true := by decide +kernel
theorem batch19Stage49 : batchTest batch19 49 batch19Tabs[49] = true := by decide +kernel
theorem batch19Stage50 : batchTest batch19 50 batch19Tabs[50] = true := by decide +kernel
theorem batch19Stage51 : batchTest batch19 51 batch19Tabs[51] = true := by decide +kernel
theorem batch19Stage52 : batchTest batch19 52 batch19Tabs[52] = true := by decide +kernel
theorem batch19Stage53 : batchTest batch19 53 batch19Tabs[53] = true := by decide +kernel
theorem batch19Stage54 : batchTest batch19 54 batch19Tabs[54] = true := by decide +kernel
theorem batch19Stage55 : batchTest batch19 55 batch19Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
