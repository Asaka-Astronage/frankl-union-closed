module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage80 : batchTest batch17 80 batch17Tabs[80] = true := by decide +kernel
theorem batch17Stage81 : batchTest batch17 81 batch17Tabs[81] = true := by decide +kernel
theorem batch17Stage82 : batchTest batch17 82 batch17Tabs[82] = true := by decide +kernel
theorem batch17Stage83 : batchTest batch17 83 batch17Tabs[83] = true := by decide +kernel
theorem batch17Stage84 : batchTest batch17 84 batch17Tabs[84] = true := by decide +kernel
theorem batch17Stage85 : batchTest batch17 85 batch17Tabs[85] = true := by decide +kernel
theorem batch17Stage86 : batchTest batch17 86 batch17Tabs[86] = true := by decide +kernel
theorem batch17Stage87 : batchTest batch17 87 batch17Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
