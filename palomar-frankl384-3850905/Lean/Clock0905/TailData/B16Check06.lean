module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage48 : batchTest batch16 48 batch16Tabs[48] = true := by decide +kernel
theorem batch16Stage49 : batchTest batch16 49 batch16Tabs[49] = true := by decide +kernel
theorem batch16Stage50 : batchTest batch16 50 batch16Tabs[50] = true := by decide +kernel
theorem batch16Stage51 : batchTest batch16 51 batch16Tabs[51] = true := by decide +kernel
theorem batch16Stage52 : batchTest batch16 52 batch16Tabs[52] = true := by decide +kernel
theorem batch16Stage53 : batchTest batch16 53 batch16Tabs[53] = true := by decide +kernel
theorem batch16Stage54 : batchTest batch16 54 batch16Tabs[54] = true := by decide +kernel
theorem batch16Stage55 : batchTest batch16 55 batch16Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
