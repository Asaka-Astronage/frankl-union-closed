module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage48 : batchTest batch24 48 batch24Tabs[48] = true := by decide +kernel
theorem batch24Stage49 : batchTest batch24 49 batch24Tabs[49] = true := by decide +kernel
theorem batch24Stage50 : batchTest batch24 50 batch24Tabs[50] = true := by decide +kernel
theorem batch24Stage51 : batchTest batch24 51 batch24Tabs[51] = true := by decide +kernel
theorem batch24Stage52 : batchTest batch24 52 batch24Tabs[52] = true := by decide +kernel
theorem batch24Stage53 : batchTest batch24 53 batch24Tabs[53] = true := by decide +kernel
theorem batch24Stage54 : batchTest batch24 54 batch24Tabs[54] = true := by decide +kernel
theorem batch24Stage55 : batchTest batch24 55 batch24Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
