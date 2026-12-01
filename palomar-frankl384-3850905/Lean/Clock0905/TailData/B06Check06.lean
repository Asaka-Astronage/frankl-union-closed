module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage48 : batchTest batch6 48 batch6Tabs[48] = true := by decide +kernel
theorem batch6Stage49 : batchTest batch6 49 batch6Tabs[49] = true := by decide +kernel
theorem batch6Stage50 : batchTest batch6 50 batch6Tabs[50] = true := by decide +kernel
theorem batch6Stage51 : batchTest batch6 51 batch6Tabs[51] = true := by decide +kernel
theorem batch6Stage52 : batchTest batch6 52 batch6Tabs[52] = true := by decide +kernel
theorem batch6Stage53 : batchTest batch6 53 batch6Tabs[53] = true := by decide +kernel
theorem batch6Stage54 : batchTest batch6 54 batch6Tabs[54] = true := by decide +kernel
theorem batch6Stage55 : batchTest batch6 55 batch6Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
