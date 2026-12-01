module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage48 : batchTest batch12 48 batch12Tabs[48] = true := by decide +kernel
theorem batch12Stage49 : batchTest batch12 49 batch12Tabs[49] = true := by decide +kernel
theorem batch12Stage50 : batchTest batch12 50 batch12Tabs[50] = true := by decide +kernel
theorem batch12Stage51 : batchTest batch12 51 batch12Tabs[51] = true := by decide +kernel
theorem batch12Stage52 : batchTest batch12 52 batch12Tabs[52] = true := by decide +kernel
theorem batch12Stage53 : batchTest batch12 53 batch12Tabs[53] = true := by decide +kernel
theorem batch12Stage54 : batchTest batch12 54 batch12Tabs[54] = true := by decide +kernel
theorem batch12Stage55 : batchTest batch12 55 batch12Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
