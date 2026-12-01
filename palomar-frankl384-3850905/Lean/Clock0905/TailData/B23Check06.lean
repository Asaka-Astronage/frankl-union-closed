module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage48 : batchTest batch23 48 batch23Tabs[48] = true := by decide +kernel
theorem batch23Stage49 : batchTest batch23 49 batch23Tabs[49] = true := by decide +kernel
theorem batch23Stage50 : batchTest batch23 50 batch23Tabs[50] = true := by decide +kernel
theorem batch23Stage51 : batchTest batch23 51 batch23Tabs[51] = true := by decide +kernel
theorem batch23Stage52 : batchTest batch23 52 batch23Tabs[52] = true := by decide +kernel
theorem batch23Stage53 : batchTest batch23 53 batch23Tabs[53] = true := by decide +kernel
theorem batch23Stage54 : batchTest batch23 54 batch23Tabs[54] = true := by decide +kernel
theorem batch23Stage55 : batchTest batch23 55 batch23Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
