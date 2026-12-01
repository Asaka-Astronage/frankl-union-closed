module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage48 : batchTest batch9 48 batch9Tabs[48] = true := by decide +kernel
theorem batch9Stage49 : batchTest batch9 49 batch9Tabs[49] = true := by decide +kernel
theorem batch9Stage50 : batchTest batch9 50 batch9Tabs[50] = true := by decide +kernel
theorem batch9Stage51 : batchTest batch9 51 batch9Tabs[51] = true := by decide +kernel
theorem batch9Stage52 : batchTest batch9 52 batch9Tabs[52] = true := by decide +kernel
theorem batch9Stage53 : batchTest batch9 53 batch9Tabs[53] = true := by decide +kernel
theorem batch9Stage54 : batchTest batch9 54 batch9Tabs[54] = true := by decide +kernel
theorem batch9Stage55 : batchTest batch9 55 batch9Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
