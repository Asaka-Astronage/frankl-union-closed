module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage80 : batchTest batch9 80 batch9Tabs[80] = true := by decide +kernel
theorem batch9Stage81 : batchTest batch9 81 batch9Tabs[81] = true := by decide +kernel
theorem batch9Stage82 : batchTest batch9 82 batch9Tabs[82] = true := by decide +kernel
theorem batch9Stage83 : batchTest batch9 83 batch9Tabs[83] = true := by decide +kernel
theorem batch9Stage84 : batchTest batch9 84 batch9Tabs[84] = true := by decide +kernel
theorem batch9Stage85 : batchTest batch9 85 batch9Tabs[85] = true := by decide +kernel
theorem batch9Stage86 : batchTest batch9 86 batch9Tabs[86] = true := by decide +kernel
theorem batch9Stage87 : batchTest batch9 87 batch9Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
