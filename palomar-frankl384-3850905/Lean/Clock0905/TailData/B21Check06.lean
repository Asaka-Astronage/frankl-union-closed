module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage48 : batchTest batch21 48 batch21Tabs[48] = true := by decide +kernel
theorem batch21Stage49 : batchTest batch21 49 batch21Tabs[49] = true := by decide +kernel
theorem batch21Stage50 : batchTest batch21 50 batch21Tabs[50] = true := by decide +kernel
theorem batch21Stage51 : batchTest batch21 51 batch21Tabs[51] = true := by decide +kernel
theorem batch21Stage52 : batchTest batch21 52 batch21Tabs[52] = true := by decide +kernel
theorem batch21Stage53 : batchTest batch21 53 batch21Tabs[53] = true := by decide +kernel
theorem batch21Stage54 : batchTest batch21 54 batch21Tabs[54] = true := by decide +kernel
theorem batch21Stage55 : batchTest batch21 55 batch21Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
