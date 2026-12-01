module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage80 : batchTest batch1 80 batch1Tabs[80] = true := by decide +kernel
theorem batch1Stage81 : batchTest batch1 81 batch1Tabs[81] = true := by decide +kernel
theorem batch1Stage82 : batchTest batch1 82 batch1Tabs[82] = true := by decide +kernel
theorem batch1Stage83 : batchTest batch1 83 batch1Tabs[83] = true := by decide +kernel
theorem batch1Stage84 : batchTest batch1 84 batch1Tabs[84] = true := by decide +kernel
theorem batch1Stage85 : batchTest batch1 85 batch1Tabs[85] = true := by decide +kernel
theorem batch1Stage86 : batchTest batch1 86 batch1Tabs[86] = true := by decide +kernel
theorem batch1Stage87 : batchTest batch1 87 batch1Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
