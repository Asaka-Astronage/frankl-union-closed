module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage48 : batchTest batch1 48 batch1Tabs[48] = true := by decide +kernel
theorem batch1Stage49 : batchTest batch1 49 batch1Tabs[49] = true := by decide +kernel
theorem batch1Stage50 : batchTest batch1 50 batch1Tabs[50] = true := by decide +kernel
theorem batch1Stage51 : batchTest batch1 51 batch1Tabs[51] = true := by decide +kernel
theorem batch1Stage52 : batchTest batch1 52 batch1Tabs[52] = true := by decide +kernel
theorem batch1Stage53 : batchTest batch1 53 batch1Tabs[53] = true := by decide +kernel
theorem batch1Stage54 : batchTest batch1 54 batch1Tabs[54] = true := by decide +kernel
theorem batch1Stage55 : batchTest batch1 55 batch1Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
