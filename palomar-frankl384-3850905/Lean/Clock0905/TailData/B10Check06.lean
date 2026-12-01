module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage48 : batchTest batch10 48 batch10Tabs[48] = true := by decide +kernel
theorem batch10Stage49 : batchTest batch10 49 batch10Tabs[49] = true := by decide +kernel
theorem batch10Stage50 : batchTest batch10 50 batch10Tabs[50] = true := by decide +kernel
theorem batch10Stage51 : batchTest batch10 51 batch10Tabs[51] = true := by decide +kernel
theorem batch10Stage52 : batchTest batch10 52 batch10Tabs[52] = true := by decide +kernel
theorem batch10Stage53 : batchTest batch10 53 batch10Tabs[53] = true := by decide +kernel
theorem batch10Stage54 : batchTest batch10 54 batch10Tabs[54] = true := by decide +kernel
theorem batch10Stage55 : batchTest batch10 55 batch10Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
