module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage48 : batchTest batch4 48 batch4Tabs[48] = true := by decide +kernel
theorem batch4Stage49 : batchTest batch4 49 batch4Tabs[49] = true := by decide +kernel
theorem batch4Stage50 : batchTest batch4 50 batch4Tabs[50] = true := by decide +kernel
theorem batch4Stage51 : batchTest batch4 51 batch4Tabs[51] = true := by decide +kernel
theorem batch4Stage52 : batchTest batch4 52 batch4Tabs[52] = true := by decide +kernel
theorem batch4Stage53 : batchTest batch4 53 batch4Tabs[53] = true := by decide +kernel
theorem batch4Stage54 : batchTest batch4 54 batch4Tabs[54] = true := by decide +kernel
theorem batch4Stage55 : batchTest batch4 55 batch4Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
