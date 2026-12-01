module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage48 : batchTest batch25 48 batch25Tabs[48] = true := by decide +kernel
theorem batch25Stage49 : batchTest batch25 49 batch25Tabs[49] = true := by decide +kernel
theorem batch25Stage50 : batchTest batch25 50 batch25Tabs[50] = true := by decide +kernel
theorem batch25Stage51 : batchTest batch25 51 batch25Tabs[51] = true := by decide +kernel
theorem batch25Stage52 : batchTest batch25 52 batch25Tabs[52] = true := by decide +kernel
theorem batch25Stage53 : batchTest batch25 53 batch25Tabs[53] = true := by decide +kernel
theorem batch25Stage54 : batchTest batch25 54 batch25Tabs[54] = true := by decide +kernel
theorem batch25Stage55 : batchTest batch25 55 batch25Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
