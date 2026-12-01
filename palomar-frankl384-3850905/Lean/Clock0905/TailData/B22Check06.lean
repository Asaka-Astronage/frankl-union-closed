module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage48 : batchTest batch22 48 batch22Tabs[48] = true := by decide +kernel
theorem batch22Stage49 : batchTest batch22 49 batch22Tabs[49] = true := by decide +kernel
theorem batch22Stage50 : batchTest batch22 50 batch22Tabs[50] = true := by decide +kernel
theorem batch22Stage51 : batchTest batch22 51 batch22Tabs[51] = true := by decide +kernel
theorem batch22Stage52 : batchTest batch22 52 batch22Tabs[52] = true := by decide +kernel
theorem batch22Stage53 : batchTest batch22 53 batch22Tabs[53] = true := by decide +kernel
theorem batch22Stage54 : batchTest batch22 54 batch22Tabs[54] = true := by decide +kernel
theorem batch22Stage55 : batchTest batch22 55 batch22Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
