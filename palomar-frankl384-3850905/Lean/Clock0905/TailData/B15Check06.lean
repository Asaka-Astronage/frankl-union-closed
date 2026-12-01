module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage48 : batchTest batch15 48 batch15Tabs[48] = true := by decide +kernel
theorem batch15Stage49 : batchTest batch15 49 batch15Tabs[49] = true := by decide +kernel
theorem batch15Stage50 : batchTest batch15 50 batch15Tabs[50] = true := by decide +kernel
theorem batch15Stage51 : batchTest batch15 51 batch15Tabs[51] = true := by decide +kernel
theorem batch15Stage52 : batchTest batch15 52 batch15Tabs[52] = true := by decide +kernel
theorem batch15Stage53 : batchTest batch15 53 batch15Tabs[53] = true := by decide +kernel
theorem batch15Stage54 : batchTest batch15 54 batch15Tabs[54] = true := by decide +kernel
theorem batch15Stage55 : batchTest batch15 55 batch15Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
