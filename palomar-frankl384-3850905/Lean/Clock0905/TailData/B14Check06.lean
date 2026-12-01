module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage48 : batchTest batch14 48 batch14Tabs[48] = true := by decide +kernel
theorem batch14Stage49 : batchTest batch14 49 batch14Tabs[49] = true := by decide +kernel
theorem batch14Stage50 : batchTest batch14 50 batch14Tabs[50] = true := by decide +kernel
theorem batch14Stage51 : batchTest batch14 51 batch14Tabs[51] = true := by decide +kernel
theorem batch14Stage52 : batchTest batch14 52 batch14Tabs[52] = true := by decide +kernel
theorem batch14Stage53 : batchTest batch14 53 batch14Tabs[53] = true := by decide +kernel
theorem batch14Stage54 : batchTest batch14 54 batch14Tabs[54] = true := by decide +kernel
theorem batch14Stage55 : batchTest batch14 55 batch14Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
