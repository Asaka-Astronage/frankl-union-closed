module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage48 : batchTest batch29 48 batch29Tabs[48] = true := by decide +kernel
theorem batch29Stage49 : batchTest batch29 49 batch29Tabs[49] = true := by decide +kernel
theorem batch29Stage50 : batchTest batch29 50 batch29Tabs[50] = true := by decide +kernel
theorem batch29Stage51 : batchTest batch29 51 batch29Tabs[51] = true := by decide +kernel
theorem batch29Stage52 : batchTest batch29 52 batch29Tabs[52] = true := by decide +kernel
theorem batch29Stage53 : batchTest batch29 53 batch29Tabs[53] = true := by decide +kernel
theorem batch29Stage54 : batchTest batch29 54 batch29Tabs[54] = true := by decide +kernel
theorem batch29Stage55 : batchTest batch29 55 batch29Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
