module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage80 : batchTest batch19 80 batch19Tabs[80] = true := by decide +kernel
theorem batch19Stage81 : batchTest batch19 81 batch19Tabs[81] = true := by decide +kernel
theorem batch19Stage82 : batchTest batch19 82 batch19Tabs[82] = true := by decide +kernel
theorem batch19Stage83 : batchTest batch19 83 batch19Tabs[83] = true := by decide +kernel
theorem batch19Stage84 : batchTest batch19 84 batch19Tabs[84] = true := by decide +kernel
theorem batch19Stage85 : batchTest batch19 85 batch19Tabs[85] = true := by decide +kernel
theorem batch19Stage86 : batchTest batch19 86 batch19Tabs[86] = true := by decide +kernel
theorem batch19Stage87 : batchTest batch19 87 batch19Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
