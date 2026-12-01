module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage48 : batchTest batch20 48 batch20Tabs[48] = true := by decide +kernel
theorem batch20Stage49 : batchTest batch20 49 batch20Tabs[49] = true := by decide +kernel
theorem batch20Stage50 : batchTest batch20 50 batch20Tabs[50] = true := by decide +kernel
theorem batch20Stage51 : batchTest batch20 51 batch20Tabs[51] = true := by decide +kernel
theorem batch20Stage52 : batchTest batch20 52 batch20Tabs[52] = true := by decide +kernel
theorem batch20Stage53 : batchTest batch20 53 batch20Tabs[53] = true := by decide +kernel
theorem batch20Stage54 : batchTest batch20 54 batch20Tabs[54] = true := by decide +kernel
theorem batch20Stage55 : batchTest batch20 55 batch20Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
