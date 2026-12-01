module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage48 : batchTest batch8 48 batch8Tabs[48] = true := by decide +kernel
theorem batch8Stage49 : batchTest batch8 49 batch8Tabs[49] = true := by decide +kernel
theorem batch8Stage50 : batchTest batch8 50 batch8Tabs[50] = true := by decide +kernel
theorem batch8Stage51 : batchTest batch8 51 batch8Tabs[51] = true := by decide +kernel
theorem batch8Stage52 : batchTest batch8 52 batch8Tabs[52] = true := by decide +kernel
theorem batch8Stage53 : batchTest batch8 53 batch8Tabs[53] = true := by decide +kernel
theorem batch8Stage54 : batchTest batch8 54 batch8Tabs[54] = true := by decide +kernel
theorem batch8Stage55 : batchTest batch8 55 batch8Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
