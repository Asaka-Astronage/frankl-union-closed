module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage48 : batchTest batch28 48 batch28Tabs[48] = true := by decide +kernel
theorem batch28Stage49 : batchTest batch28 49 batch28Tabs[49] = true := by decide +kernel
theorem batch28Stage50 : batchTest batch28 50 batch28Tabs[50] = true := by decide +kernel
theorem batch28Stage51 : batchTest batch28 51 batch28Tabs[51] = true := by decide +kernel
theorem batch28Stage52 : batchTest batch28 52 batch28Tabs[52] = true := by decide +kernel
theorem batch28Stage53 : batchTest batch28 53 batch28Tabs[53] = true := by decide +kernel
theorem batch28Stage54 : batchTest batch28 54 batch28Tabs[54] = true := by decide +kernel
theorem batch28Stage55 : batchTest batch28 55 batch28Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
