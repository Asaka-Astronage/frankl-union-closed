module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage48 : batchTest batch18 48 batch18Tabs[48] = true := by decide +kernel
theorem batch18Stage49 : batchTest batch18 49 batch18Tabs[49] = true := by decide +kernel
theorem batch18Stage50 : batchTest batch18 50 batch18Tabs[50] = true := by decide +kernel
theorem batch18Stage51 : batchTest batch18 51 batch18Tabs[51] = true := by decide +kernel
theorem batch18Stage52 : batchTest batch18 52 batch18Tabs[52] = true := by decide +kernel
theorem batch18Stage53 : batchTest batch18 53 batch18Tabs[53] = true := by decide +kernel
theorem batch18Stage54 : batchTest batch18 54 batch18Tabs[54] = true := by decide +kernel
theorem batch18Stage55 : batchTest batch18 55 batch18Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
