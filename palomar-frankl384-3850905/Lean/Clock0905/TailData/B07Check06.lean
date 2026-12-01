module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage48 : batchTest batch7 48 batch7Tabs[48] = true := by decide +kernel
theorem batch7Stage49 : batchTest batch7 49 batch7Tabs[49] = true := by decide +kernel
theorem batch7Stage50 : batchTest batch7 50 batch7Tabs[50] = true := by decide +kernel
theorem batch7Stage51 : batchTest batch7 51 batch7Tabs[51] = true := by decide +kernel
theorem batch7Stage52 : batchTest batch7 52 batch7Tabs[52] = true := by decide +kernel
theorem batch7Stage53 : batchTest batch7 53 batch7Tabs[53] = true := by decide +kernel
theorem batch7Stage54 : batchTest batch7 54 batch7Tabs[54] = true := by decide +kernel
theorem batch7Stage55 : batchTest batch7 55 batch7Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
