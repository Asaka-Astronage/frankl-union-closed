module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage48 : batchTest batch27 48 batch27Tabs[48] = true := by decide +kernel
theorem batch27Stage49 : batchTest batch27 49 batch27Tabs[49] = true := by decide +kernel
theorem batch27Stage50 : batchTest batch27 50 batch27Tabs[50] = true := by decide +kernel
theorem batch27Stage51 : batchTest batch27 51 batch27Tabs[51] = true := by decide +kernel
theorem batch27Stage52 : batchTest batch27 52 batch27Tabs[52] = true := by decide +kernel
theorem batch27Stage53 : batchTest batch27 53 batch27Tabs[53] = true := by decide +kernel
theorem batch27Stage54 : batchTest batch27 54 batch27Tabs[54] = true := by decide +kernel
theorem batch27Stage55 : batchTest batch27 55 batch27Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
