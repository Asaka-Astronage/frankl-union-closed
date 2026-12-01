module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage48 : batchTest batch5 48 batch5Tabs[48] = true := by decide +kernel
theorem batch5Stage49 : batchTest batch5 49 batch5Tabs[49] = true := by decide +kernel
theorem batch5Stage50 : batchTest batch5 50 batch5Tabs[50] = true := by decide +kernel
theorem batch5Stage51 : batchTest batch5 51 batch5Tabs[51] = true := by decide +kernel
theorem batch5Stage52 : batchTest batch5 52 batch5Tabs[52] = true := by decide +kernel
theorem batch5Stage53 : batchTest batch5 53 batch5Tabs[53] = true := by decide +kernel
theorem batch5Stage54 : batchTest batch5 54 batch5Tabs[54] = true := by decide +kernel
theorem batch5Stage55 : batchTest batch5 55 batch5Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
