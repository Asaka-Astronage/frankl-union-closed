module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage80 : batchTest batch27 80 batch27Tabs[80] = true := by decide +kernel
theorem batch27Stage81 : batchTest batch27 81 batch27Tabs[81] = true := by decide +kernel
theorem batch27Stage82 : batchTest batch27 82 batch27Tabs[82] = true := by decide +kernel
theorem batch27Stage83 : batchTest batch27 83 batch27Tabs[83] = true := by decide +kernel
theorem batch27Stage84 : batchTest batch27 84 batch27Tabs[84] = true := by decide +kernel
theorem batch27Stage85 : batchTest batch27 85 batch27Tabs[85] = true := by decide +kernel
theorem batch27Stage86 : batchTest batch27 86 batch27Tabs[86] = true := by decide +kernel
theorem batch27Stage87 : batchTest batch27 87 batch27Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
