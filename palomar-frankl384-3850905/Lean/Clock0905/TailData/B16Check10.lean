module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage80 : batchTest batch16 80 batch16Tabs[80] = true := by decide +kernel
theorem batch16Stage81 : batchTest batch16 81 batch16Tabs[81] = true := by decide +kernel
theorem batch16Stage82 : batchTest batch16 82 batch16Tabs[82] = true := by decide +kernel
theorem batch16Stage83 : batchTest batch16 83 batch16Tabs[83] = true := by decide +kernel
theorem batch16Stage84 : batchTest batch16 84 batch16Tabs[84] = true := by decide +kernel
theorem batch16Stage85 : batchTest batch16 85 batch16Tabs[85] = true := by decide +kernel
theorem batch16Stage86 : batchTest batch16 86 batch16Tabs[86] = true := by decide +kernel
theorem batch16Stage87 : batchTest batch16 87 batch16Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
