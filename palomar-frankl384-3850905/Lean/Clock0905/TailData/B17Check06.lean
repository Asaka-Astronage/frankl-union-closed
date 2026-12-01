module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage48 : batchTest batch17 48 batch17Tabs[48] = true := by decide +kernel
theorem batch17Stage49 : batchTest batch17 49 batch17Tabs[49] = true := by decide +kernel
theorem batch17Stage50 : batchTest batch17 50 batch17Tabs[50] = true := by decide +kernel
theorem batch17Stage51 : batchTest batch17 51 batch17Tabs[51] = true := by decide +kernel
theorem batch17Stage52 : batchTest batch17 52 batch17Tabs[52] = true := by decide +kernel
theorem batch17Stage53 : batchTest batch17 53 batch17Tabs[53] = true := by decide +kernel
theorem batch17Stage54 : batchTest batch17 54 batch17Tabs[54] = true := by decide +kernel
theorem batch17Stage55 : batchTest batch17 55 batch17Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
