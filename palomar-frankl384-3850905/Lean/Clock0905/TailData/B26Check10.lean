module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage80 : batchTest batch26 80 batch26Tabs[80] = true := by decide +kernel
theorem batch26Stage81 : batchTest batch26 81 batch26Tabs[81] = true := by decide +kernel
theorem batch26Stage82 : batchTest batch26 82 batch26Tabs[82] = true := by decide +kernel
theorem batch26Stage83 : batchTest batch26 83 batch26Tabs[83] = true := by decide +kernel
theorem batch26Stage84 : batchTest batch26 84 batch26Tabs[84] = true := by decide +kernel
theorem batch26Stage85 : batchTest batch26 85 batch26Tabs[85] = true := by decide +kernel
theorem batch26Stage86 : batchTest batch26 86 batch26Tabs[86] = true := by decide +kernel
theorem batch26Stage87 : batchTest batch26 87 batch26Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
