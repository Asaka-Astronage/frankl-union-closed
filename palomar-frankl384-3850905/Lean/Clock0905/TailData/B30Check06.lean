module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage48 : batchTest batch30 48 batch30Tabs[48] = true := by decide +kernel
theorem batch30Stage49 : batchTest batch30 49 batch30Tabs[49] = true := by decide +kernel
theorem batch30Stage50 : batchTest batch30 50 batch30Tabs[50] = true := by decide +kernel
theorem batch30Stage51 : batchTest batch30 51 batch30Tabs[51] = true := by decide +kernel
theorem batch30Stage52 : batchTest batch30 52 batch30Tabs[52] = true := by decide +kernel
theorem batch30Stage53 : batchTest batch30 53 batch30Tabs[53] = true := by decide +kernel
theorem batch30Stage54 : batchTest batch30 54 batch30Tabs[54] = true := by decide +kernel
theorem batch30Stage55 : batchTest batch30 55 batch30Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
