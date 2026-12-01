module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage48 : batchTest batch26 48 batch26Tabs[48] = true := by decide +kernel
theorem batch26Stage49 : batchTest batch26 49 batch26Tabs[49] = true := by decide +kernel
theorem batch26Stage50 : batchTest batch26 50 batch26Tabs[50] = true := by decide +kernel
theorem batch26Stage51 : batchTest batch26 51 batch26Tabs[51] = true := by decide +kernel
theorem batch26Stage52 : batchTest batch26 52 batch26Tabs[52] = true := by decide +kernel
theorem batch26Stage53 : batchTest batch26 53 batch26Tabs[53] = true := by decide +kernel
theorem batch26Stage54 : batchTest batch26 54 batch26Tabs[54] = true := by decide +kernel
theorem batch26Stage55 : batchTest batch26 55 batch26Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
